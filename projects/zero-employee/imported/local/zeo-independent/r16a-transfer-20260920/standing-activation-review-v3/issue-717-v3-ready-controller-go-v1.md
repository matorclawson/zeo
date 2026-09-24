# Act5 and Act6 passed; separate Act7 ready

Operator bootstrapped v3 via activate-reviewed-v3 --activate; actual evidence preflight-1443410572. Runtime observations show PREPARING19:34:26Z then ENABLED19:34:36Z. Old stdout BLOCKED lines belong to v1/v2, not v3. V3-specific current observations, launchd state and provider readback establish current state.

Go readiness reads: exact v3 owner digest, agent4 no_schedule=false, fresh heartbeat and correctpool; Runtime pipeline47/workflow118 assignedagent4, clone succeeded and runtime-full-go-gate started. Guest live executable hash matches admitted agent hash; pinned image is executing. Captured provider raw logs and decoded text include make verify. Capacity margin after job writes about53.7GB (~50GiB), above96GiB reserve plus20% floor. Fresh observations regenerated again by controller preflight; historical pipeline45 not reused.

Controller Go tool compiled, --check passed with fresh readiness refresh; publisher/lifecycle/template digests verified against installed bytes, unexpired standing authority; volume/image/clock and worker policy verified. No Keychain probe or controller activation occurred. The runtime alone will read the App key when operator starts it.

Operator Act7, after source review:

```
/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/activate-controller --activate
```

The tool rechecks readiness before a create-once dispatch and starts only the standing controller. Stops for independent lifecycle/App readback. If any check fails, retain output; no blind replay. HTTP401/auth failures pause with no retry. Go source and manifest are included. This is an operator helper, not newly admitted runtime code.

No merge/ruleset/revocation or DuckTyper change. PR132 needs independent exact-head approval and App attestation; current PR readback attached. Next after operator Act7: lifecycle readback, supported runtime request if needed, then unattended receipt/check chain on exact58d06c7a.

## Evidence 1: controller.go

SHA256 `b3cfac8fd419320888529163e3851e1e38f48ab015af8bfcb2634ff04f4c743b`

```text
0001: // Operator Act7. --check is read-only; --activate starts only the controller.
0002: package main
0003: 
0004: import (
0005: 	"bytes"
0006: 	"crypto/sha256"
0007: 	"encoding/json"
0008: 	"fmt"
0009: 	"os"
0010: 	"os/exec"
0011: 	"path/filepath"
0012: 	"strings"
0013: 	"syscall"
0014: 	"time"
0015: )
0016: 
0017: const p = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3"
0018: const cr = "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime"
0019: const wr = "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920"
0020: const colima = "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima"
0021: 
0022: var out string
0023: 
0024: func must(e error) {
0025: 	if e != nil {
0026: 		panic(e)
0027: 	}
0028: }
0029: func check(b bool, s string) {
0030: 	if !b {
0031: 		panic(s)
0032: 	}
0033: }
0034: func read(n string) []byte { b, e := os.ReadFile(n); must(e); return b }
0035: func sha(b []byte) string  { return fmt.Sprintf("%x", sha256.Sum256(b)) }
0036: func run(name string, input []byte, args ...string) ([]byte, error) {
0037: 	c := exec.Command(args[0], args[1:]...)
0038: 	c.Env = append(os.Environ(), "COLIMA_HOME=/Volumes/ZeoOrg20260920/runtime-ci/colima")
0039: 	if input != nil {
0040: 		c.Stdin = bytes.NewReader(input)
0041: 	}
0042: 	b, e := c.CombinedOutput()
0043: 	must(os.WriteFile(filepath.Join(out, name), b, 0600))
0044: 	return b, e
0045: }
0046: func main() {
0047: 	syscall.Umask(0077)
0048: 	check(len(os.Args) == 2 && (os.Args[1] == "--check" || os.Args[1] == "--activate"), "use --check or --activate")
0049: 	var e error
0050: 	out, e = os.MkdirTemp(p, "controller-preflight-")
0051: 	must(e)
0052: 	defer func() {
0053: 		if r := recover(); r != nil {
0054: 			must(os.WriteFile(out+"/STOP.txt", []byte(fmt.Sprint(r)+"\n"), 0600))
0055: 			fmt.Fprintln(os.Stderr, "STOP", r, "Evidence", out)
0056: 			os.Exit(1)
0057: 		}
0058: 	}()
0059: 	for _, line := range strings.Split(strings.TrimSpace(string(read(p+"/controller-prepared.sha256"))), "\n") {
0060: 		v := strings.SplitN(line, "  ", 2)
0061: 		check(len(v) == 2 && sha(read(v[1])) == v[0], "prepared file changed")
0062: 	}
0063: 	binary := "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64"
0064: 	check(sha(read(binary)) == "54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1", "binary changed")
0065: 	check(sha(read(colima)) == "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf", "Colima changed")
0066: 	var b struct {
0067: 		Live     bool   `json:"live_install"`
0068: 		Root     string `json:"root"`
0069: 		Expires  string `json:"expires_at"`
0070: 		Digest   string `json:"publisher_digest"`
0071: 		Template string `json:"template_digest"`
0072: 	}
0073: 	must(json.Unmarshal(read("/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/authority-install-dispatched/binding.json"), &b))
0074: 	check(b.Live && b.Root == cr && b.Digest == "645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603", "binding mismatch")
0075: 	expiry, e := time.Parse(time.RFC3339, b.Expires)
0076: 	must(e)
0077: 	check(time.Now().Before(expiry), "authority expired")
0078: 	check(sha(read(cr+"/delivery-authority/policies/org-runtime-publisher-20260920-v1.json")) == b.Digest, "publisher mismatch")
0079: 	_, e = os.Lstat(cr + "/delivery-authority/revocations/org-runtime-publisher-20260920-v1.json")
0080: 	check(os.IsNotExist(e), "revoked or unverifiable")
0081: 	var lifecycle struct {
0082: 		Publisher string `json:"publisher_digest"`
0083: 		Template  string `json:"template_digest"`
0084: 	}
0085: 	must(json.Unmarshal(read(cr+"/server-ci/policies/org-runtime-production-20260920-v1.json"), &lifecycle))
0086: 	check(lifecycle.Publisher == b.Digest && lifecycle.Template == b.Template, "lifecycle mismatch")
0087: 	check(sha(read(cr+"/local-ci/plans/org-runtime-server-20260920-v1.json")) == b.Template, "plan mismatch")
0088: 	vol, e := run("volume.plist", nil, "/usr/sbin/diskutil", "info", "-plist", "/Volumes/ZeoOrg20260920")
0089: 	must(e)
0090: 	uuid, e := run("uuid.txt", vol, "/usr/bin/plutil", "-extract", "VolumeUUID", "raw", "-o", "-", "-")
0091: 	must(e)
0092: 	check(strings.TrimSpace(string(uuid)) == "283DC34E-1271-47EF-A696-21AB1555BE35", "volume mismatch")
0093: 	clock := read("/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-approved-blocks-v3/check-clock-v1.sh")
0094: 	_, e = run("clock.txt", clock, colima, "ssh", "--profile", "wp-linux-org", "--", "sh", "-s")
0095: 	must(e)
0096: 	img, e := run("image.json", nil, colima, "ssh", "--profile", "wp-linux-org", "--", "docker", "image", "inspect", "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562")
0097: 	must(e)
0098: 	var imgs []struct {
0099: 		ID string `json:"Id"`
0100: 	}
0101: 	must(json.Unmarshal(img, &imgs))
0102: 	check(len(imgs) == 1 && imgs[0].ID == "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562", "image mismatch")
0103: 	// Refresh all provider/runtime readiness observations immediately before bootstrap.
0104: 	_, e = run("fresh-readiness.txt", nil, p+"/readiness-readback")
0105: 	must(e)
0106: 	var ready struct {
0107: 		Agent  int       `json:"agent_id"`
0108: 		Repo   int       `json:"repository_id"`
0109: 		State  string    `json:"worker_state"`
0110: 		Policy string    `json:"worker_policy_id"`
0111: 		Pool   string    `json:"pool"`
0112: 		Real   bool      `json:"real_pipeline_observed"`
0113: 		At     time.Time `json:"observed_at"`
0114: 	}
0115: 	must(json.Unmarshal(read(p+"/readiness-07.json"), &ready))
0116: 	check(ready.Agent == 4 && ready.Repo == 2 && ready.State == "ENABLED" && ready.Policy == "org-runtime-worker-20260920-v3" && ready.Pool == "zeo-org-20260920" && ready.Real && time.Since(ready.At) < 2*time.Minute, "fresh readiness mismatch")
0117: 	check(sha(read(wr+"/local-ci/workers/org-runtime-worker-20260920-v3/policy.json")) == "5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4", "worker policy changed")
0118: 	domain := fmt.Sprintf("gui/%d", os.Getuid())
0119: 	label := "org.zeroemployee.zeo.ci.controller.org.20260920"
0120: 	_, e = run("controller-before.txt", nil, "/bin/launchctl", "print", domain+"/"+label)
0121: 	ex, ok := e.(*exec.ExitError)
0122: 	check(ok && ex.ExitCode() == 113, "controller already loaded or launchctl unavailable")
0123: 	must(os.WriteFile(out+"/binding-verified.txt", []byte("publisher and lifecycle match "+b.Digest+"\n"), 0600))
0124: 	if os.Args[1] == "--check" {
0125: 		fmt.Println("CONTROLLER PREFLIGHT PASSED; no activation. Evidence", out)
0126: 		return
0127: 	}
0128: 	must(os.Mkdir(p+"/controller-activation-dispatched", 0700))
0129: 	_, e = run("bootstrap.txt", nil, "/bin/launchctl", "bootstrap", domain, p+"/controller.plist")
0130: 	must(e)
0131: 	_, e = run("launchd-readback.txt", nil, "/bin/launchctl", "print", domain+"/"+label)
0132: 	must(e)
0133: 	fmt.Println("BOOTSTRAPPED", p+"/controller.plist", "STOP for independent lifecycle/App readback. Evidence", out)
0134: }
```

## Evidence 2: controller.plist

SHA256 `123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae`

```text
0001: <?xml version="1.0" encoding="UTF-8"?>
0002: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
0003: <plist version="1.0">
0004: <dict>
0005: 	<key>EnvironmentVariables</key>
0006: 	<dict>
0007: 		<key>HOME</key>
0008: 		<string>/Users/rodbot</string>
0009: 		<key>LC_ALL</key>
0010: 		<string>C</string>
0011: 		<key>PATH</key>
0012: 		<string>/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin</string>
0013: 	</dict>
0014: 	<key>ExitTimeOut</key>
0015: 	<integer>40</integer>
0016: 	<key>KeepAlive</key>
0017: 	<dict>
0018: 		<key>SuccessfulExit</key>
0019: 		<false/>
0020: 	</dict>
0021: 	<key>Label</key>
0022: 	<string>org.zeroemployee.zeo.ci.controller.org.20260920</string>
0023: 	<key>ProgramArguments</key>
0024: 	<array>
0025: 		<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64</string>
0026: 		<string>ci</string>
0027: 		<string>server</string>
0028: 		<string>serve</string>
0029: 		<string>--runtime-root</string>
0030: 		<string>/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime</string>
0031: 		<string>--policy</string>
0032: 		<string>org-runtime-production-20260920-v1</string>
0033: 		<string>--interval</string>
0034: 		<string>60</string>
0035: 	</array>
0036: 	<key>RunAtLoad</key>
0037: 	<true/>
0038: 	<key>StandardErrorPath</key>
0039: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stderr</string>
0040: 	<key>StandardOutPath</key>
0041: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/controller.stdout</string>
0042: 	<key>ThrottleInterval</key>
0043: 	<integer>15</integer>
0044: </dict>
0045: </plist>
```

## Evidence 3: controller-prepared.sha256

SHA256 `7191542dff491411ae74bd0d8fdc75e9034eafc90273c4812da1cbbec8022d36`

```text
0001: b3cfac8fd419320888529163e3851e1e38f48ab015af8bfcb2634ff04f4c743b  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller.go
0002: da9e8267e5e0529aa7ad3172671854baa4deb8629e27ceeb1cf0f2e618539ded  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/activate-controller
0003: 123bac255a088806f8abdfd6306622bb7ce1a510f778868b86639a933882e9ae  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/controller.plist
0004: f34a3cb3c38f387329a024b467b1bc6bd8f68d2e97830a4c27d83b378a0cbdbc  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness.go
0005: 6f8baf00c028995b60851fd2eb6b471fb625085e28520b7d0836c91fb33d5571  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-readback
0006: 5533947b9c5414348f47c1a11fa624ee4a61e601d8b85302779885b68a409a80  /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-approved-blocks-v3/check-clock-v1.sh
```

## Evidence 4: readiness.go

SHA256 `f34a3cb3c38f387329a024b467b1bc6bd8f68d2e97830a4c27d83b378a0cbdbc`

```text
0001: package main
0002: 
0003: import (
0004: 	"bytes"
0005: 	"crypto/sha256"
0006: 	"encoding/json"
0007: 	"fmt"
0008: 	"io"
0009: 	"net/http"
0010: 	"os"
0011: 	"os/exec"
0012: 	"path/filepath"
0013: 	"strings"
0014: 	"syscall"
0015: 	"time"
0016: )
0017: 
0018: const p = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3"
0019: const root = "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920"
0020: 
0021: var out string
0022: 
0023: func must(e error) {
0024: 	if e != nil {
0025: 		panic(e)
0026: 	}
0027: }
0028: func check(b bool, s string) {
0029: 	if !b {
0030: 		panic(s)
0031: 	}
0032: }
0033: func read(n string) []byte    { b, e := os.ReadFile(n); must(e); return b }
0034: func save(n string, b []byte) { must(os.WriteFile(out+"/"+n, b, 0600)) }
0035: func js(n string, v any)      { b, e := json.MarshalIndent(v, "", "  "); must(e); save(n, append(b, '\n')) }
0036: 
0037: type Step struct {
0038: 	ID      int    `json:"id"`
0039: 	Name    string `json:"name"`
0040: 	State   string `json:"state"`
0041: 	Started int64  `json:"started"`
0042: }
0043: type Workflow struct {
0044: 	ID       int    `json:"id"`
0045: 	Agent    int    `json:"agent_id"`
0046: 	State    string `json:"state"`
0047: 	Children []Step `json:"children"`
0048: }
0049: type Pipeline struct {
0050: 	ID        int        `json:"id"`
0051: 	Number    int        `json:"number"`
0052: 	Status    string     `json:"status"`
0053: 	Started   int64      `json:"started"`
0054: 	Workflows []Workflow `json:"workflows"`
0055: }
0056: 
0057: func main() {
0058: 	syscall.Umask(0077)
0059: 	var e error
0060: 	out, e = os.MkdirTemp(p, "readiness-")
0061: 	must(e)
0062: 	defer func() {
0063: 		if r := recover(); r != nil {
0064: 			js("STOP.json", map[string]any{"reason": fmt.Sprint(r), "at": time.Now().UTC()})
0065: 			fmt.Fprintln(os.Stderr, "STOP", r, "Evidence", out)
0066: 			os.Exit(1)
0067: 		}
0068: 	}()
0069: 	paths, e := filepath.Glob(root + "/local-ci/workers/org-runtime-worker-20260920-v3/observations/*.json")
0070: 	must(e)
0071: 	check(len(paths) > 0, "no worker observations")
0072: 	var obs struct {
0073: 		State string    `json:"state"`
0074: 		At    time.Time `json:"at"`
0075: 	}
0076: 	must(json.Unmarshal(read(paths[len(paths)-1]), &obs))
0077: 	check(obs.State == "ENABLED", "worker not ENABLED")
0078: 	for i, f := range paths {
0079: 		save(fmt.Sprintf("observation%d.json", i), read(f))
0080: 	}
0081: 	enabled := obs.At
0082: 	c := exec.Command("/bin/launchctl", "print", "gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v3")
0083: 	b, e := c.CombinedOutput()
0084: 	save("launchd.txt", b)
0085: 	must(e)
0086: 	check(bytes.Contains(b, []byte("state = running")), "worker label not running")
0087: 	owner := read("/Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-worker-admission-owner.json")
0088: 	save("owner.json", owner)
0089: 	var claim struct {
0090: 		Root   string `json:"root"`
0091: 		Digest string `json:"policy_digest"`
0092: 	}
0093: 	must(json.Unmarshal(owner, &claim))
0094: 	check(claim.Root == root && claim.Digest == "5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4", "wrong owner")
0095: 	fd, e := syscall.Open("/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token", syscall.O_RDONLY|syscall.O_NOFOLLOW, 0)
0096: 	must(e)
0097: 	f := os.NewFile(uintptr(fd), "credential")
0098: 	st, e := f.Stat()
0099: 	must(e)
0100: 	check(st.Mode().IsRegular() && st.Mode().Perm()&0077 == 0 && st.Size() <= 16384 && st.Sys().(*syscall.Stat_t).Uid == uint32(os.Getuid()), "credential custody")
0101: 	secret, e := io.ReadAll(io.LimitReader(f, 16385))
0102: 	must(e)
0103: 	must(f.Close())
0104: 	token := strings.TrimSpace(string(secret))
0105: 	check(token != "" && !strings.ContainsAny(token, "\r\n\x00"), "credential shape")
0106: 	client := http.Client{Timeout: 15 * time.Second, CheckRedirect: func(*http.Request, []*http.Request) error { return fmt.Errorf("redirect refused") }}
0107: 	get := func(path string) []byte {
0108: 		r, e := http.NewRequest("GET", "https://mac-mini.tail29b7b0.ts.net:8443"+path, nil)
0109: 		must(e)
0110: 		r.Header.Set("Authorization", "Bearer "+token)
0111: 		res, e := client.Do(r)
0112: 		if e != nil {
0113: 			panic("provider unavailable; no retry")
0114: 		}
0115: 		defer res.Body.Close()
0116: 		check(res.StatusCode == 200, fmt.Sprintf("HTTP%d; no retry", res.StatusCode))
0117: 		b, e := io.ReadAll(io.LimitReader(res.Body, 8<<20))
0118: 		must(e)
0119: 		check(len(b) < 8<<20, "response bound")
0120: 		return b
0121: 	}
0122: 	agentRead := func() {
0123: 		var agent map[string]json.RawMessage
0124: 		must(json.Unmarshal(get("/api/agents/4"), &agent))
0125: 		var id int
0126: 		var paused bool
0127: 		var contact int64
0128: 		var labels map[string]string
0129: 		must(json.Unmarshal(agent["id"], &id))
0130: 		must(json.Unmarshal(agent["no_schedule"], &paused))
0131: 		must(json.Unmarshal(agent["last_contact"], &contact))
0132: 		must(json.Unmarshal(agent["custom_labels"], &labels))
0133: 		check(id == 4 && !paused && labels["!pool"] == "zeo-org-20260920", "agent not enabled in expected pool")
0134: 		check(time.Now().Unix()-contact >= 0 && time.Now().Unix()-contact < 30, "heartbeat stale")
0135: 		public := map[string]json.RawMessage{}
0136: 		for _, k := range []string{"id", "no_schedule", "last_contact", "custom_labels", "version", "capacity", "backend", "platform"} {
0137: 			public[k] = agent[k]
0138: 		}
0139: 		js("agent4.json", public)
0140: 	}
0141: 	agentRead()
0142: 	raw := get("/api/repos/2/pipelines?perPage=50&page=1")
0143: 	save("pipeline-list.json", raw)
0144: 	var rows []Pipeline
0145: 	must(json.Unmarshal(raw, &rows))
0146: 	var selected Pipeline
0147: 	var wf Workflow
0148: 	var gate Step
0149: 	for _, r := range rows {
0150: 		if r.Started < enabled.Unix() || r.Status != "running" && r.Status != "success" {
0151: 			continue
0152: 		}
0153: 		raw = get(fmt.Sprintf("/api/repos/2/pipelines/%d", r.Number))
0154: 		var d Pipeline
0155: 		must(json.Unmarshal(raw, &d))
0156: 		for _, w := range d.Workflows {
0157: 			if w.Agent != 4 {
0158: 				continue
0159: 			}
0160: 			clone := false
0161: 			var g Step
0162: 			for _, s := range w.Children {
0163: 				if s.Name == "git" && s.State == "success" {
0164: 					clone = true
0165: 				}
0166: 				if s.Name == "runtime-full-go-gate" && s.Started >= enabled.Unix() && (s.State == "running" || s.State == "success") {
0167: 					g = s
0168: 				}
0169: 			}
0170: 			if clone && g.ID != 0 {
0171: 				selected = d
0172: 				wf = w
0173: 				gate = g
0174: 				save("selected-pipeline.json", raw)
0175: 				break
0176: 			}
0177: 		}
0178: 		if selected.ID != 0 {
0179: 			break
0180: 		}
0181: 	}
0182: 	check(selected.ID != 0, "no fresh agent4 clone+gate start observed")
0183: 	logs := get(fmt.Sprintf("/api/repos/2/logs/%d/%d", selected.Number, gate.ID))
0184: 	save("gate-logs.json", logs)
0185: 	check(len(bytes.TrimSpace(logs)) > 2, "gate logs empty")
0186: 	var logRows []struct {
0187: 		Data []byte `json:"data"`
0188: 	}
0189: 	must(json.Unmarshal(logs, &logRows))
0190: 	var decoded bytes.Buffer
0191: 	for _, row := range logRows {
0192: 		decoded.Write(row.Data)
0193: 		decoded.WriteByte('\n')
0194: 	}
0195: 	save("gate-logs.txt", decoded.Bytes())
0196: 	check(bytes.Contains(decoded.Bytes(), []byte("make verify")), "gate invocation not in logs")
0197: 	c = exec.Command("/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima", "ssh", "--profile", "wp-linux-org", "--", "sh", "-c", `set -eu; pid=$(systemctl show zeo-woodpecker-agent.service -p MainPID --value); test "$pid" -gt 1; sha256sum "/proc/$pid/exe"; docker ps --format '{{.ID}} {{.Image}} {{.Names}} {{.Status}}'`)
0198: 	c.Env = append(os.Environ(), "COLIMA_HOME=/Volumes/ZeoOrg20260920/runtime-ci/colima")
0199: 	b, e = c.CombinedOutput()
0200: 	save("guest-runtime.txt", b)
0201: 	must(e)
0202: 	check(bytes.Contains(b, []byte("0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831")), "agent executable hash mismatch")
0203: 	var capacity []map[string]any
0204: 	for _, r := range []struct {
0205: 		path    string
0206: 		reserve uint64
0207: 	}{{"/Volumes/ZeoOrg20260920", 96 << 30}, {"/Volumes/AIPEMedia1", 160 << 30}} {
0208: 		var s syscall.Statfs_t
0209: 		must(syscall.Statfs(r.path, &s))
0210: 		total := uint64(s.Blocks) * uint64(s.Bsize)
0211: 		free := uint64(s.Bavail) * uint64(s.Bsize)
0212: 		floor := (total + 4) / 5
0213: 		check(free >= floor && free-floor >= r.reserve, "capacity refusal")
0214: 		capacity = append(capacity, map[string]any{"path": r.path, "free": free, "floor": floor, "reserve": r.reserve, "margin": free - floor - r.reserve})
0215: 	}
0216: 	js("capacity.json", capacity)
0217: 	agentRead()
0218: 	latest, e := filepath.Glob(root + "/local-ci/workers/org-runtime-worker-20260920-v3/observations/*.json")
0219: 	must(e)
0220: 	must(json.Unmarshal(read(latest[len(latest)-1]), &obs))
0221: 	check(obs.State == "ENABLED", "worker parked during readback")
0222: 	evidence := map[string]string{}
0223: 	entries, e := os.ReadDir(out)
0224: 	must(e)
0225: 	for _, f := range entries {
0226: 		evidence[f.Name()] = fmt.Sprintf("%x", sha256.Sum256(read(out+"/"+f.Name())))
0227: 	}
0228: 	report := map[string]any{"agent_id": 4, "repository_id": 2, "pool": "zeo-org-20260920", "worker_state": "ENABLED", "worker_policy_id": "org-runtime-worker-20260920-v3", "real_pipeline_observed": true, "pipeline_id": selected.ID, "pipeline_number": selected.Number, "workflow_id": wf.ID, "gate_step_id": gate.ID, "observed_at": time.Now().UTC(), "evidence_directory": out, "evidence_sha256": evidence}
0229: 	js("readiness-07.json", report)
0230: 	must(os.WriteFile(p+"/readiness-07.json", read(out+"/readiness-07.json"), 0600))
0231: 	fmt.Println("READINESS-07 PASSED pipeline", selected.Number, "workflow", wf.ID, "Evidence", out)
0232: }
```

## Evidence 5: readiness-07.json

SHA256 `c6aa7cea6bc6eb6f77281df5276253b9eb6b8523ed3aa636cb60563cfc949117`

```text
0001: {
0002:   "agent_id": 4,
0003:   "evidence_directory": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1564130902",
0004:   "evidence_sha256": {
0005:     "agent4.json": "49e03aa9e538708186f6788c537c8a5f93493600dd11a556ad6c84d67e98c364",
0006:     "capacity.json": "10da7e158964dd59b6cf5419926f6d41f1d9a157dd7ee005618ec4eccb3ab8de",
0007:     "gate-logs.json": "5344b91b08bc75588675948206afb6a9f3b90e94f5a1cf7cabb332909f5c5e2f",
0008:     "gate-logs.txt": "6d3d4b2d1d58ee470b75b9eef3e233d728c4f8f90dad239f3f8a3f3c58b42c88",
0009:     "guest-runtime.txt": "3cbf27f9e2657e7eb03933bc32e0bb44fb87e12717e2b49ea4d960b082c0511e",
0010:     "launchd.txt": "b90fdb64be6d416ec18167ac631c6e8c4ab4d57de46a39c35026f17d6d4f9641",
0011:     "observation0.json": "09a6a59d72852bf349ac7682de81986a86c2941047f2f8bd48090ed9ed38a941",
0012:     "observation1.json": "5a9ff3998c2d8e001186b12c2ee262d117cdbc2e6f22364ef2782f50634e962b",
0013:     "owner.json": "7cccfe88ceea328b5b7a9064057be23dd174239dcdc72b27ad3084d327cb76f0",
0014:     "pipeline-list.json": "7813fd3d20f74eafb149cfc5e06a79ac6e6bde13809c0505d2ee5a8e30501e62",
0015:     "selected-pipeline.json": "12aa133725d46c1ca63733fbc0a67fd6e1e0681cc112d5e1838e5664e34c4533"
0016:   },
0017:   "gate_step_id": 481,
0018:   "observed_at": "2026-09-20T19:38:09.677873Z",
0019:   "pipeline_id": 383,
0020:   "pipeline_number": 47,
0021:   "pool": "zeo-org-20260920",
0022:   "real_pipeline_observed": true,
0023:   "repository_id": 2,
0024:   "worker_policy_id": "org-runtime-worker-20260920-v3",
0025:   "worker_state": "ENABLED",
0026:   "workflow_id": 118
0027: }
```

## Evidence 6: pr132-before-controller.json

SHA256 `de834845e40edecdec2671187fc0b1b1d19603e760cc1a6b9599fc41d706ff67`

```text
0001: {"headRefOid":"58d06c7aed009c90b3fdf3458827a10d5e42e2a1","reviewDecision":"REVIEW_REQUIRED","state":"OPEN","statusCheckRollup":[]}
```

## Evidence 7: readiness-1564130902/agent4.json

SHA256 `49e03aa9e538708186f6788c537c8a5f93493600dd11a556ad6c84d67e98c364`

```text
0001: {
0002:   "backend": "docker",
0003:   "capacity": 1,
0004:   "custom_labels": {
0005:     "!pool": "zeo-org-20260920",
0006:     "platform": "linux/arm64",
0007:     "repo": "*"
0008:   },
0009:   "id": 4,
0010:   "last_contact": 1789933085,
0011:   "no_schedule": false,
0012:   "platform": "linux/arm64",
0013:   "version": "3.18.1"
0014: }
```

## Evidence 8: readiness-1564130902/capacity.json

SHA256 `10da7e158964dd59b6cf5419926f6d41f1d9a157dd7ee005618ec4eccb3ab8de`

```text
0001: [
0002:   {
0003:     "floor": 41231686042,
0004:     "free": 197383557120,
0005:     "margin": 53072655974,
0006:     "path": "/Volumes/ZeoOrg20260920",
0007:     "reserve": 103079215104
0008:   },
0009:   {
0010:     "floor": 200040454554,
0011:     "free": 623431954432,
0012:     "margin": 251592808038,
0013:     "path": "/Volumes/AIPEMedia1",
0014:     "reserve": 171798691840
0015:   }
0016: ]
```

## Evidence 9: readiness-1564130902/gate-logs.json

SHA256 `5344b91b08bc75588675948206afb6a9f3b90e94f5a1cf7cabb332909f5c5e2f`

```text
0001: [{"id":130950,"step_id":481,"time":0,"line":0,"data":"KyB0ZXN0ICIkKGdpdCByZXYtcGFyc2UgSEVBRCkiID0gIiRDSV9DT01NSVRfU0hBIg==","type":0},{"id":130951,"step_id":481,"time":0,"line":1,"data":"KyB0ZXN0ICEgLWUgL3Zhci9ydW4vZG9ja2VyLnNvY2s=","type":0},{"id":130952,"step_id":481,"time":0,"line":2,"data":"KyB0ZXN0ICEgLWUgL1VzZXJz","type":0},{"id":130953,"step_id":481,"time":0,"line":3,"data":"KyB0ZXN0IC16ICIi","type":0},{"id":130954,"step_id":481,"time":0,"line":4,"data":"KyBjaG93biAtUiA2NTUzNDo2NTUzNCAu","type":0},{"id":130955,"step_id":481,"time":0,"line":5,"data":"KyBzdSAtcyAvYmluL2Jhc2ggbm9ib2R5IC1jICdzZXQgLWV1byBwaXBlZmFpbDsgdGVzdCAiJChpZCAtdSkiIC1uZSAwOyBleHBvcnQgSE9NRT0vb3B0L3plby1ob21lIEdPQ0FDSEU9L29wdC96ZW8taG9tZS9jYWNoZSBHT01PRENBQ0hFPS9vcHQvemVvLWhvbWUvbW9kOyBleHBvcnQgR09UT09MQ0hBSU49bG9jYWwgR09NQVhQUk9DUz0yIEdPRkxBR1M9LXA9MjsgaWYgdGVzdCAiJENJX0NPTU1JVF9SRUYiID0gcmVmcy9oZWFkcy9tYWluOyB0aGVu","type":0},{"id":130956,"step_id":481,"time":0,"line":6,"data":"ICBSRUxFQVNFX0JBU0U9JChnaXQgcmV2LXBhcnNlIEhFQUReMSk7","type":0},{"id":130957,"step_id":481,"time":0,"line":7,"data":"ZWxpZiB0ZXN0ICIkQ0lfUElQRUxJTkVfRVZFTlQiID0gbWFudWFsOyB0aGVu","type":0},{"id":130958,"step_id":481,"time":0,"line":8,"data":"ICBSRUxFQVNFX0JBU0U9JChnaXQgcmV2LXBhcnNlIC0tdmVyaWZ5ICIkWkVPX0dPVkVSTkFOQ0VfQkFTRV57Y29tbWl0fSIpOw==","type":0},{"id":130959,"step_id":481,"time":0,"line":9,"data":"ZWxzZQ==","type":0},{"id":130960,"step_id":481,"time":0,"line":10,"data":"ICBSRUxFQVNFX0JBU0U9JChnaXQgcmV2LXBhcnNlIHJlZnMvcmVtb3Rlcy9vcmlnaW4vbWFpbik7","type":0},{"id":130961,"step_id":481,"time":0,"line":11,"data":"Zmk7IGV4cG9ydCBSRUxFQVNFX0JBU0U7IHByaW50ZiAiWkVPX0dPVkVSTkFOQ0VfUkFOR0UgJXMgJXM=","type":0},{"id":130962,"step_id":481,"time":0,"line":12,"data":"IiAiJFJFTEVBU0VfQkFTRSIgIiRDSV9DT01NSVRfU0hBIjsgbWFrZSB2ZXJpZnk7IHByaW50ZiAibWFrZSB2ZXJpZnkgR1JFRU46IGV2ZXJ5IGNvbmZpZ3VyZWQgR28gY29ycHVzIGdhdGUgcGFzc2Vk","type":0},{"id":130963,"step_id":481,"time":0,"line":13,"data":"Iic=","type":0},{"id":130964,"step_id":481,"time":0,"line":14,"data":"WkVPX0dPVkVSTkFOQ0VfUkFOR0UgYWE1OWUwNDQwOTYzZTA5ZTY2Nzg0YmFmNTNkMjg1YzFmZTEzYjM2ZCA2ZjI2NTM1YjYzNDYwYjI1NjY1ZjViNGVhMTdmMWRjZDcyZTA1YjM1","type":0},{"id":130965,"step_id":481,"time":8,"line":15,"data":"cHJvamVjdCByZWdpc3RyeSB2YWxpZA==","type":0},{"id":130966,"step_id":481,"time":8,"line":16,"data":"ICB6ZW8tcnVudGltZTogQUNUSVZFICh2ZXJpZnktcnVudGltZSwgdmVyaWZ5LXByb2plY3RzKQ==","type":0},{"id":130967,"step_id":481,"time":8,"line":17,"data":"ICB6ZW8tYXBwOiBQTEFOTkVEICh2ZXJpZnktYXBwKQ==","type":0},{"id":130968,"step_id":481,"time":8,"line":18,"data":"G1szNG1SdW5uaW5nIEdvIFVuaXQgMSBnYXRlLi4uGyhCG1tt","type":0},{"id":130969,"step_id":481,"time":88,"line":19,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8JMzcuMDU3cw==","type":0},{"id":130970,"step_id":481,"time":88,"line":20,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tYXBwLXN1cHBvcnQJMS4wMTJz","type":0},{"id":130971,"step_id":481,"time":88,"line":21,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tYXJjaGl2ZS1hdWRpdAkxLjAwOHM=","type":0},{"id":130972,"step_id":481,"time":88,"line":22,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tYm9vdHN0cmFwCTEuMDE1cw==","type":0},{"id":130973,"step_id":481,"time":88,"line":23,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tY2ktZ3Vlc3QJW25vIHRlc3QgZmlsZXNd","type":0},{"id":130974,"step_id":481,"time":88,"line":24,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tY2ktcG9saWN5LW1pcnJvcglbbm8gdGVzdCBmaWxlc10=","type":0},{"id":130975,"step_id":481,"time":88,"line":25,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tY2ktcG9saWN5LXJlbGVhc2UJW25vIHRlc3QgZmlsZXNd","type":0},{"id":130976,"step_id":481,"time":88,"line":26,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tY3V0b3ZlcgkxLjA2NHM=","type":0},{"id":130977,"step_id":481,"time":88,"line":27,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tbmF0aXZlLWNvbnRyb2xsZXIJW25vIHRlc3QgZmlsZXNd","type":0},{"id":130978,"step_id":481,"time":88,"line":28,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tbmF0aXZlLXJ1bm5lcgkxLjAxOHM=","type":0},{"id":130979,"step_id":481,"time":88,"line":29,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tb3JnLWdvdmVybmFuY2UJW25vIHRlc3QgZmlsZXNd","type":0},{"id":130980,"step_id":481,"time":88,"line":30,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tcmVsZWFzZS1zdXBwb3J0CTEuMDIxcw==","type":0},{"id":130981,"step_id":481,"time":88,"line":31,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NtZC96ZW8tcmVwby1jaGVjawlbbm8gdGVzdCBmaWxlc10=","type":0},{"id":130982,"step_id":481,"time":88,"line":32,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2NvbnRyYWN0cwkxLjIyNnM=","type":0},{"id":130983,"step_id":481,"time":88,"line":33,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2FyY2hpdmVhdWRpdAkxLjMyOHM=","type":0},{"id":130984,"step_id":481,"time":88,"line":34,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2F1dGhvcmluZwkyLjI1NXM=","type":0},{"id":130985,"step_id":481,"time":88,"line":35,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2F1dGhvcml0eWdhdGUJNy41NzNz","type":0},{"id":130986,"step_id":481,"time":88,"line":36,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2F1dGhvcml6YXRpb24JMS4yMjVz","type":0},{"id":130987,"step_id":481,"time":88,"line":37,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2F1dG9ub215CTEuMDM2cw==","type":0},{"id":130988,"step_id":481,"time":89,"line":38,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2Jvb3RzdHJhcHRvb2xzCTExLjU4NXM=","type":0},{"id":130989,"step_id":481,"time":94,"line":39,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2JvdW5kZWR0b29sCTUuODMwcw==","type":0},{"id":130990,"step_id":481,"time":94,"line":40,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2J1aWxkaWRlbnRpdHkJMS4wMDdz","type":0},{"id":130991,"step_id":481,"time":94,"line":41,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NhcGFiaWxpdGllcwkxLjAxMHM=","type":0},{"id":130992,"step_id":481,"time":94,"line":42,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NpcG9saWN5Z2F0ZQkxLjczM3M=","type":0},{"id":130993,"step_id":481,"time":94,"line":43,"data":"PyAgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NpcG9saWN5Z2F0ZS90ZXN0Zml4dHVyZXMJW25vIHRlc3QgZmlsZXNd","type":0},{"id":130994,"step_id":481,"time":141,"line":44,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NpcG9saWN5bWlycm9yCTQ3LjMxMnM=","type":0},{"id":130995,"step_id":481,"time":141,"line":45,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NpcG9saWN5cmVsZWFzZQk0Ljc3NnM=","type":0},{"id":130996,"step_id":481,"time":141,"line":46,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NpdXNhZ2UJMS4wMTlz","type":0},{"id":130997,"step_id":481,"time":141,"line":47,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NvbnNvbGVnZW9tZXRyeQkxLjA2N3M=","type":0},{"id":130998,"step_id":481,"time":141,"line":48,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NvbnNvbGV2aWV3CTYuMTA4cw==","type":0},{"id":130999,"step_id":481,"time":141,"line":49,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NvbnRleHRsZWRnZXIJMS4wNjNz","type":0},{"id":131000,"step_id":481,"time":141,"line":50,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NvcnB1cwkxLjUyOXM=","type":0},{"id":131001,"step_id":481,"time":141,"line":51,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2NvcnB1c211dGF0aW9uCTIuMjc2cw==","type":0},{"id":131002,"step_id":481,"time":141,"line":52,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2N1c3RvZGlhbnJlY292ZXJ5CTE1LjI4NHM=","type":0},{"id":131003,"step_id":481,"time":142,"line":53,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2RlbGl2ZXJ5CTYuOTY3cw==","type":0},{"id":131004,"step_id":481,"time":142,"line":54,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2RvY3RyaW5lY2hlY2sJMS4wMjdz","type":0},{"id":131005,"step_id":481,"time":143,"line":55,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2RvbWFpbgkxLjAxNXM=","type":0},{"id":131006,"step_id":481,"time":143,"line":56,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2V2aWRlbmNlbWFwCTEuMDE0cw==","type":0},{"id":131007,"step_id":481,"time":147,"line":57,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2dvdmVybmFuY2UJMi45NDdz","type":0},{"id":131008,"step_id":481,"time":147,"line":58,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2d1ZXN0Y2xlYW51cAkxLjA0OHM=","type":0},{"id":131009,"step_id":481,"time":147,"line":59,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2luZmVyZW5jZWFkYXB0ZXIJMS4wOTlz","type":0},{"id":131010,"step_id":481,"time":147,"line":60,"data":"b2sgIAlnaXRodWIuY29tL3plcm9lbXBsb3llZW9yZy96ZXJvLWVtcGxveWVlL2ludGVybmFsL2xlZ2FjeXF1ZXJ5CTEuMDA1cw==","type":0}]
```

## Evidence 10: readiness-1564130902/gate-logs.txt

SHA256 `6d3d4b2d1d58ee470b75b9eef3e233d728c4f8f90dad239f3f8a3f3c58b42c88`

```text
0001: + test "$(git rev-parse HEAD)" = "$CI_COMMIT_SHA"
0002: + test ! -e /var/run/docker.sock
0003: + test ! -e /Users
0004: + test -z ""
0005: + chown -R 65534:65534 .
0006: + su -s /bin/bash nobody -c 'set -euo pipefail; test "$(id -u)" -ne 0; export HOME=/opt/zeo-home GOCACHE=/opt/zeo-home/cache GOMODCACHE=/opt/zeo-home/mod; export GOTOOLCHAIN=local GOMAXPROCS=2 GOFLAGS=-p=2; if test "$CI_COMMIT_REF" = refs/heads/main; then
0007:   RELEASE_BASE=$(git rev-parse HEAD^1);
0008: elif test "$CI_PIPELINE_EVENT" = manual; then
0009:   RELEASE_BASE=$(git rev-parse --verify "$ZEO_GOVERNANCE_BASE^{commit}");
0010: else
0011:   RELEASE_BASE=$(git rev-parse refs/remotes/origin/main);
0012: fi; export RELEASE_BASE; printf "ZEO_GOVERNANCE_RANGE %s %s
0013: " "$RELEASE_BASE" "$CI_COMMIT_SHA"; make verify; printf "make verify GREEN: every configured Go corpus gate passed
0014: "'
0015: ZEO_GOVERNANCE_RANGE aa59e0440963e09e66784baf53d285c1fe13b36d 6f26535b63460b25665f5b4ea17f1dcd72e05b35
0016: project registry valid
0017:   zeo-runtime: ACTIVE (verify-runtime, verify-projects)
0018:   zeo-app: PLANNED (verify-app)
0019: [34mRunning Go Unit 1 gate...(B[m
0020: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo	37.057s
0021: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-app-support	1.012s
0022: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-archive-audit	1.008s
0023: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap	1.015s
0024: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-guest	[no test files]
0025: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-mirror	[no test files]
0026: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-ci-policy-release	[no test files]
0027: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-cutover	1.064s
0028: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-controller	[no test files]
0029: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-native-runner	1.018s
0030: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-org-governance	[no test files]
0031: ok  	github.com/zeroemployeeorg/zero-employee/cmd/zeo-release-support	1.021s
0032: ?   	github.com/zeroemployeeorg/zero-employee/cmd/zeo-repo-check	[no test files]
0033: ok  	github.com/zeroemployeeorg/zero-employee/contracts	1.226s
0034: ok  	github.com/zeroemployeeorg/zero-employee/internal/archiveaudit	1.328s
0035: ok  	github.com/zeroemployeeorg/zero-employee/internal/authoring	2.255s
0036: ok  	github.com/zeroemployeeorg/zero-employee/internal/authoritygate	7.573s
0037: ok  	github.com/zeroemployeeorg/zero-employee/internal/authorization	1.225s
0038: ok  	github.com/zeroemployeeorg/zero-employee/internal/autonomy	1.036s
0039: ok  	github.com/zeroemployeeorg/zero-employee/internal/bootstraptools	11.585s
0040: ok  	github.com/zeroemployeeorg/zero-employee/internal/boundedtool	5.830s
0041: ok  	github.com/zeroemployeeorg/zero-employee/internal/buildidentity	1.007s
0042: ok  	github.com/zeroemployeeorg/zero-employee/internal/capabilities	1.010s
0043: ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate	1.733s
0044: ?   	github.com/zeroemployeeorg/zero-employee/internal/cipolicygate/testfixtures	[no test files]
0045: ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicymirror	47.312s
0046: ok  	github.com/zeroemployeeorg/zero-employee/internal/cipolicyrelease	4.776s
0047: ok  	github.com/zeroemployeeorg/zero-employee/internal/ciusage	1.019s
0048: ok  	github.com/zeroemployeeorg/zero-employee/internal/consolegeometry	1.067s
0049: ok  	github.com/zeroemployeeorg/zero-employee/internal/consoleview	6.108s
0050: ok  	github.com/zeroemployeeorg/zero-employee/internal/contextledger	1.063s
0051: ok  	github.com/zeroemployeeorg/zero-employee/internal/corpus	1.529s
0052: ok  	github.com/zeroemployeeorg/zero-employee/internal/corpusmutation	2.276s
0053: ok  	github.com/zeroemployeeorg/zero-employee/internal/custodianrecovery	15.284s
0054: ok  	github.com/zeroemployeeorg/zero-employee/internal/delivery	6.967s
0055: ok  	github.com/zeroemployeeorg/zero-employee/internal/doctrinecheck	1.027s
0056: ok  	github.com/zeroemployeeorg/zero-employee/internal/domain	1.015s
0057: ok  	github.com/zeroemployeeorg/zero-employee/internal/evidencemap	1.014s
0058: ok  	github.com/zeroemployeeorg/zero-employee/internal/governance	2.947s
0059: ok  	github.com/zeroemployeeorg/zero-employee/internal/guestcleanup	1.048s
0060: ok  	github.com/zeroemployeeorg/zero-employee/internal/inferenceadapter	1.099s
0061: ok  	github.com/zeroemployeeorg/zero-employee/internal/legacyquery	1.005s
```

## Evidence 11: readiness-1564130902/guest-runtime.txt

SHA256 `3cbf27f9e2657e7eb03933bc32e0bb44fb87e12717e2b49ea4d960b082c0511e`

```text
0001: 0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831  /proc/2024/exe
0002: f31df14cac0f 195bad14b6a0 wp_01M2ZJTN8MMM2CSNX05EQFYVM3 Up 3 minutes
```

## Evidence 12: readiness-1564130902/launchd.txt

SHA256 `b90fdb64be6d416ec18167ac631c6e8c4ab4d57de46a39c35026f17d6d4f9641`

```text
0001: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v3 = {
0002: 	active count = 1
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/worker.plist
0004: 	type = LaunchAgent
0005: 	state = running
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		worker
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
0015: 		--plan
0016: 		org-runtime-worker-20260920-v3
0017: 		--resting-exit
0018: 	}
0019: 
0020: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
0021: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
0022: 	inherited environment = {
0023: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0024: 	}
0025: 
0026: 	default environment = {
0027: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0028: 	}
0029: 
0030: 	environment = {
0031: 		OSLogRateLimit => 64
0032: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0033: 		LC_ALL => C
0034: 		HOME => /Users/rodbot
0035: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920.v3
0036: 	}
0037: 
0038: 	domain = gui/501 [100037]
0039: 	asid = 100037
0040: 	minimum runtime = 10
0041: 	exit timeout = 40
0042: 	runs = 1
0043: 	pid = 77514
0044: 	immediate reason = speculative
0045: 	forks = 248
0046: 	execs = 1
0047: 	initialized = 1
0048: 	trampolined = 1
0049: 	started suspended = 0
0050: 	proxy started suspended = 0
0051: 	checked allocations = 0 (queried = 1)
0052: 	checked allocations reason = no host
0053: 	checked allocations flags = 0x0
0054: 	last exit code = (never exited)
0055: 
0056: 	semaphores = {
0057: 		successful exit => 0
0058: 	}
0059: 
0060: 	resource coalition = {
0061: 		ID = 283964
0062: 		type = resource
0063: 		state = active
0064: 		active count = 1
0065: 		name = org.zeroemployee.zeo.ci.worker.org.20260920.v3
0066: 	}
0067: 
0068: 	jetsam coalition = {
0069: 		ID = 283965
0070: 		type = jetsam
0071: 		state = active
0072: 		active count = 1
0073: 		name = org.zeroemployee.zeo.ci.worker.org.20260920.v3
0074: 	}
0075: 
0076: 	spawn type = background (5)
0077: 	jetsam priority = 40
0078: 	jetsam memory limit (active) = (unlimited)
0079: 	jetsam memory limit (inactive) = (unlimited)
0080: 	jetsamproperties category = daemon
0081: 	jetsam thread limit = 32
0082: 	cpumon = default
0083: 
0084: 	properties = runatload | low priority i/o | inferred program
0085: }
```

## Evidence 13: readiness-1564130902/observation0.json

SHA256 `09a6a59d72852bf349ac7682de81986a86c2941047f2f8bd48090ed9ed38a941`

```text
0001: {"state":"PREPARING","at":"2026-09-20T19:34:26.966071Z"}
```

## Evidence 14: readiness-1564130902/observation1.json

SHA256 `5a9ff3998c2d8e001186b12c2ee262d117cdbc2e6f22364ef2782f50634e962b`

```text
0001: {"state":"ENABLED","at":"2026-09-20T19:34:36.564405Z"}
```

## Evidence 15: readiness-1564130902/owner.json

SHA256 `7cccfe88ceea328b5b7a9064057be23dd174239dcdc72b27ad3084d327cb76f0`

```text
0001: {"schema":"zeo.worker-admission-owner/v1","root":"/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920","policy_digest":"5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4"}
```

## Evidence 16: readiness-1564130902/pipeline-list.json

SHA256 `7813fd3d20f74eafb149cfc5e06a79ac6e6bde13809c0505d2ee5a8e30501e62`

```text
0001: [{"id":383,"number":47,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"running","errors":null,"created":1789913813,"updated":1789932877,"started":1789932877,"finished":0,"deploy_to":"","deploy_task":"","commit":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/6f26535b63460b25665f5b4ea17f1dcd72e05b35","reviewed_by":"","reviewed":0,"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/external_storage.go","internal/localci/worker_admission_host.go","internal/localci/worker_control_root_test.go","internal/localci/worker_live_preconditions_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #137 from rodriveracom/principal/org-pool-r9-20260920\n\nAdmit fresh worker venues with isolated pool and pinned control transport","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":370,"number":45,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"killed","errors":null,"created":1789908846,"updated":1789922446,"started":1789922046,"finished":1789922446,"deploy_to":"","deploy_task":"","commit":"3ce22ae73ad5207f599b7a7284351188c9877416","branch":"main","rerun_count":0,"ref":"refs/pull/137/merge","refspec":"principal/org-pool-r9-20260920:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/137","reviewed_by":"","reviewed":0,"cancel_info":{"canceled_by_user":"profrod-principal"},"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/external_storage.go","internal/localci/worker_admission_host.go","internal/localci/worker_control_root_test.go","internal/localci/worker_live_preconditions_test.go"],"pr_draft":true,"version":"3.18.1","title":"Route runtime CI to the dedicated org pool and verify admission preconditions","message":"Route runtime CI to the dedicated org pool and verify admission preconditions","timestamp":0,"sender":"matorclawson","author_email":""},{"id":354,"number":43,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789872556,"updated":1789908848,"started":0,"finished":1789908848,"deploy_to":"","deploy_task":"","commit":"da801d1116b5d978dd66c15383ceda0bf6362443","branch":"main","rerun_count":0,"ref":"refs/pull/137/merge","refspec":"principal/org-pool-r9-20260920:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/137","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":45},"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/worker_live_preconditions_test.go"],"pr_draft":true,"version":"3.18.1","title":"Route runtime CI to the dedicated org pool and verify admission preconditions","message":"Route runtime CI to the dedicated org pool and verify admission preconditions","timestamp":0,"sender":"matorclawson","author_email":""},{"id":343,"number":42,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789868330,"updated":1789868331,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"d5b9285caadd490269af2c8bd6b7fbbbfee8d72b","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"changed_files":[".release/ducktyper-ci-terminal-evidence.md",".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/model.go","internal/localci/recovery.go","internal/localci/runner.go","internal/localci/server_evidence_bound_test.go","internal/localci/server_observer.go","internal/localci/server_policy.go","internal/localci/source_bound_test.go","internal/localci/store.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_migration_guest.go","internal/localci/worker_migration_host_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"Support bounded DuckTyper worker and trusted CI evidence","message":"Support bounded DuckTyper worker and trusted CI evidence","timestamp":0,"sender":"matorclawson","author_email":""},{"id":337,"number":40,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789867188,"updated":1789913815,"started":0,"finished":1789913815,"deploy_to":"","deploy_task":"","commit":"aa59e0440963e09e66784baf53d285c1fe13b36d","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/aa59e0440963e09e66784baf53d285c1fe13b36d","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":47},"changed_files":[".release/worker-label-migration.md",".release/worker-transition-migration-guard.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-migration-20260920/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_migration.go","internal/localci/worker_migration_guest.go","internal/localci/worker_migration_guest_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_preflight_test.go","internal/localci/worker_transition_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #136 from rodriveracom/principal/worker-v2-migration-20260920\n\nMigrate pinned worker labels with paused registration and recovery","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":335,"number":39,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789866559,"updated":1789866560,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"f8569db91b5a4549426119846e43c754b4f79751","branch":"main","rerun_count":0,"ref":"refs/pull/136/merge","refspec":"principal/worker-v2-migration-20260920:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/136","reviewed_by":"","reviewed":0,"changed_files":[".release/worker-label-migration.md",".release/worker-transition-migration-guard.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-migration-20260920/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_migration.go","internal/localci/worker_migration_guest.go","internal/localci/worker_migration_guest_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_preflight_test.go","internal/localci/worker_transition_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"Migrate pinned worker labels with paused registration and recovery","message":"Migrate pinned worker labels with paused registration and recovery","timestamp":0,"sender":"matorclawson","author_email":""},{"id":325,"number":38,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789860032,"updated":1789867189,"started":0,"finished":1789867189,"deploy_to":"","deploy_task":"","commit":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":40},"changed_files":[".release/worker-v2-admission.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-20260919/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #135 from rodriveracom/principal/worker-v2-review-20260919\n\nAdd bounded worker v2 admission and guard transition ownership","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":323,"number":37,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789858337,"updated":1789858338,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"67d049f93aeea0e6f1f74d29abe33e485e178747","branch":"main","rerun_count":0,"ref":"refs/pull/135/merge","refspec":"principal/worker-v2-review-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/135","reviewed_by":"","reviewed":0,"changed_files":[".release/worker-v2-admission.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-20260919/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"Add bounded worker v2 admission and guard transition ownership","message":"Add bounded worker v2 admission and guard transition ownership","timestamp":0,"sender":"rodriveracom","author_email":""},{"id":320,"number":35,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789857989,"updated":1789860034,"started":0,"finished":1789860034,"deploy_to":"","deploy_task":"","commit":"3fde6b61d73b03b54840eadab07d7a5a37452e41","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/3fde6b61d73b03b54840eadab07d7a5a37452e41","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":38},"changed_files":[".release/architect-acquisition-custody-continuation.md",".release/architect-binding-expiry-escalation.md",".release/architect-bootstrap-observation-expiry.md",".release/architect-canonical-facts.md",".release/architect-conversation-reconciliation.md",".release/architect-draft-utf8.md",".release/architect-exceptional-custodian-recovery.md",".release/architect-exceptional-executor.md",".release/architect-input-and-custody.md",".release/architect-missing-response.md",".release/architect-native-acquisition.md",".release/architect-native-bootstrap-proof.md",".release/architect-native-custody-export.md",".release/architect-native-partition-initialization.md",".release/architect-native-window-renewal.md",".release/architect-native-window.md",".release/architect-operator-observation.md",".release/architect-policy-admission.md",".release/architect-process-custody-lock.md",".release/architect-provider-callback-custody.md",".release/architect-recovery-observation.md",".release/architect-retirement-isolation.md",".release/architect-staged-native-recovery.md",".release/architect-stop-incarnation-fence.md",".release/architect-text-observation.md",".release/integrated-recovery-checkpoints.md",".release/isolated-provider-restoration.md",".release/native-provider-continuity.md",".release/provider-observation-isolation.md",".release/restricted-tool-execution.md",".release/standing-recovery-broker.md",".release/supervisor-custody-shutdown.md","cmd/zeo-bootstrap/main.go","cmd/zeo-bootstrap/native_acquire.go","cmd/zeo-bootstrap/native_acquire_observe_test.go","cmd/zeo-bootstrap/native_acquire_test.go","cmd/zeo-bootstrap/native_window.go","cmd/zeo-bootstrap/native_window_test.go","cmd/zeo/architect.go","cmd/zeo/architect_interaction.go","cmd/zeo/architect_interaction_test.go","cmd/zeo/architect_recovery.go","cmd/zeo/architect_recovery_test.go","cmd/zeo/architect_target.go","cmd/zeo/architect_test.go","cmd/zeo/architect_text.go","cmd/zeo/architect_text_test.go","cmd/zeo/ci_native.go","cmd/zeo/ci_native_bootstrap.go","cmd/zeo/main.go","cmd/zeo/principal.go","contracts/contracts_test.go","contracts/organization_attempt.schema.json","contracts/organization_topology_v2.schema.json","docs/acceptance/architect-bootstrap-operational-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/repository-gate.recipe.sh","docs/acceptance/architect-installer-reconciliation-20260918/continue-install.sh","docs/acceptance/architect-integrated-recovery-20260917/5247aeb-remaining-gates.recipe.sh","docs/acceptance/architect-integrated-recovery-20260917/c69ef28-repository-gate.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/5ea50af-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/9a8a8d6-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/administrator-preflight.sh","docs/acceptance/architect-native-integration-20260918/df86b59-darwin-cross-build.recipe.sh","docs/acceptance/architect-native-integration-20260918/df86b59-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/install-acquisition-tools.sh","docs/acceptance/architect-native-window-20260918/administrator-prepare.sh","docs/acceptance/architect-native-window-20260918/continue-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-attached.sh","docs/acceptance/architect-native-window-20260918/continue-guest-console.sh","docs/acceptance/architect-native-window-20260918/continue-guest-key-owners.sh","docs/acceptance/architect-native-window-20260918/continue-guest-quota.sh","docs/acceptance/architect-native-window-20260918/continue-preflight.sh","docs/acceptance/architect-native-window-20260918/continue-provisioned-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-zero.sh","docs/acceptance/architect-native-window-20260918/initialize-partition.sh","docs/acceptance/architect-native-window-20260918/inspect-acquisition-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-agent-window.sh","docs/acceptance/architect-native-window-20260918/inspect-attempt.sh","docs/acceptance/architect-native-window-20260918/inspect-container-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-guest-ssh-key.sh","docs/acceptance/architect-native-window-20260918/inspect-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-diagnostic.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-window.sh","docs/acceptance/architect-native-window-20260918/prepare-guest-console.sh","docs/acceptance/architect-native-window-20260918/prepare-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/renew-disjoint-acquisition.sh","docs/acceptance/architect-native-window-20260918/renew-window.sh","docs/acceptance/architect-native-window-20260918/test-memory-preflight.sh","docs/acceptance/architect-overnight-integration-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-overnight-integration-20260917/install-guest.sh","docs/acceptance/architect-overnight-integration-20260917/install-host.sh","docs/acceptance/architect-overnight-integration-20260917/repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-0a1ba27-repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-darwin-cross-build.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-repository-gate.recipe.sh","docs/architect-execution-boundary.md","docs/architect-integrated-recovery-20260917.md","docs/architect-integrated-recovery-plan-20260917.md","docs/architect-operator-reliability-20260916.md","docs/architect-publication-review-20260919.md","docs/architect-standing-recovery-policy-20260917.md","docs/architect-supervisor-shutdown-20260917.md","docs/models/standing-recovery-protocol.md","internal/bootstraptools/native_acquire.go","internal/bootstraptools/native_acquire_local.go","internal/bootstraptools/native_acquire_local_test.go","internal/bootstraptools/native_acquire_observe.go","internal/bootstraptools/native_acquire_observe_test.go","internal/bootstraptools/native_acquire_supervision.go","internal/bootstraptools/native_acquire_supervision_test.go","internal/bootstraptools/native_acquire_test.go","internal/bootstraptools/native_window_acquisition_effectful.go","internal/bootstraptools/native_window_acquisition_effectful_test.go","internal/bootstraptools/native_window_acquisition_guard_resume.go","internal/bootstraptools/native_window_acquisition_guard_resume_test.go","internal/bootstraptools/native_window_acquisition_resume.go","internal/bootstraptools/native_window_acquisition_resume_test.go","internal/bootstraptools/native_window_agent.go","internal/bootstraptools/native_window_agent_policy.go","internal/bootstraptools/native_window_agent_policy_test.go","internal/bootstraptools/native_window_agent_test.go","internal/bootstraptools/native_window_allocate.go","internal/bootstraptools/native_window_allocate_test.go","internal/bootstraptools/native_window_attached_resume.go","internal/bootstraptools/native_window_backing.go","internal/bootstraptools/native_window_backing_test.go","internal/bootstraptools/native_window_guest.go","internal/bootstraptools/native_window_guest_continue.go","internal/bootstraptools/native_window_guest_continue_test.go","internal/bootstraptools/native_window_guest_key.go","internal/bootstraptools/native_window_guest_key_test.go","internal/bootstraptools/native_window_guest_test.go","internal/bootstraptools/native_window_monitor.go","internal/bootstraptools/native_window_monitor_test.go","internal/bootstraptools/native_window_observe.go","internal/bootstraptools/native_window_partition_guard.go","internal/bootstraptools/native_window_partition_guard_test.go","internal/bootstraptools/native_window_partition_resume.go","internal/bootstraptools/native_window_partition_resume_test.go","internal/bootstraptools/native_window_prepare.go","internal/bootstraptools/native_window_process.go","internal/bootstraptools/native_window_process_test.go","internal/bootstraptools/native_window_reconcile.go","internal/bootstraptools/native_window_reconcile_attached.go","internal/bootstraptools/native_window_reconcile_attached_test.go","internal/bootstraptools/native_window_reconcile_test.go","internal/bootstraptools/native_window_renew.go","internal/bootstraptools/native_window_renew_test.go","internal/bootstraptools/native_window_resume.go","internal/bootstraptools/native_window_resume_test.go","internal/bootstraptools/native_window_ssh.go","internal/bootstraptools/native_window_ssh_reconcile.go","internal/bootstraptools/native_window_ssh_reconcile_test.go","internal/bootstraptools/native_window_ssh_test.go","internal/bootstraptools/native_window_whole.go","internal/bootstraptools/native_window_whole_test.go","internal/bootstraptools/native_window_zero_resume.go","internal/bootstraptools/native_window_zero_resume_test.go","internal/bootstraptools/testdata/native-image-disk9.json","internal/bootstraptools/testdata/native-unpartitioned-disk9.json","internal/bootstraptools/testdata/native-whole-disk9.json","internal/boundedtool/arch_linux_amd64.go","internal/boundedtool/arch_linux_arm64.go","internal/boundedtool/containment_linux.go","internal/boundedtool/containment_other.go","internal/boundedtool/lifecycle_linux_test.go","internal/boundedtool/read.go","internal/boundedtool/runner_linux.go","internal/boundedtool/runner_linux_test.go","internal/boundedtool/types.go","internal/custodianrecovery/admission.go","internal/custodianrecovery/canonical.go","internal/custodianrecovery/offline_approval.go","internal/custodianrecovery/offline_approval_test.go","internal/custodianrecovery/process_continuity_test.go","internal/custodianrecovery/production.go","internal/custodianrecovery/production_combined_test.go","internal/custodianrecovery/production_test.go","internal/custodianrecovery/recovery.go","internal/custodianrecovery/recovery_test.go","internal/lifecycle/allocation_custody_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_test.go","internal/lifecycle/continuity_results.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/incarnation.go","internal/lifecycle/native_continuity_test.go","internal/lifecycle/native_descendant_boundary_test.go","internal/lifecycle/native_stop_boundary_test.go","internal/lifecycle/operator_observation.go","internal/lifecycle/operator_observation_test.go","internal/lifecycle/organization_binding.go","internal/lifecycle/provider_custody.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_shutdown.go","internal/lifecycle/provider_stop_fence_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/restoration_continuity_test.go","internal/lifecycle/rotation.go","internal/lifecycle/rotation_isolation_test.go","internal/lifecycle/store.go","internal/lifecycle/supervision.go","internal/lifecycle/types.go","internal/meetings/inspect_reviews.go","internal/meetings/inspect_reviews_test.go","internal/nativeci/bootstrap_proof.go","internal/nativeci/bootstrap_proof_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/protocol.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/operator/inspect.go","internal/operator/inspect_test.go","internal/operator/operations.go","internal/operator/protocol_test.go","internal/operator/recovery.go","internal/operator/recovery_test.go","internal/operator/store.go","internal/operatorinteraction/reconcile.go","internal/operatorinteraction/reconcile_test.go","internal/operatorinteraction/store.go","internal/operatorinteraction/store_test.go","internal/organization/binding_guard.go","internal/organization/checkpoint_fence.go","internal/organization/inspect_work.go","internal/organization/inspect_work_test.go","internal/organization/organization.go","internal/organization/topology.go","internal/organization/topology_test.go","internal/organization/work.go","internal/outcomes/inspect.go","internal/outcomes/inspect_test.go","internal/outcomes/store.go","internal/relay/exceptional_reconcile.go","internal/service/api.go","internal/service/architect.go","internal/service/architect_authority.go","internal/service/architect_recovery_visibility.go","internal/service/architect_recovery_visibility_test.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/capacity.go","internal/service/coordinator.go","internal/service/endpoint_restore_ownership_test.go","internal/service/expired_binding_continuity_test.go","internal/service/native_recovery_adapter.go","internal/service/native_recovery_adapter_test.go","internal/service/operator.go","internal/service/provider_callback_shutdown_test.go","internal/service/recovery_admission.go","internal/service/recovery_admission_test.go","internal/service/recovery_configuration.go","internal/service/reliability_boundaries_test.go","internal/service/restoration_isolation_test.go","internal/service/restoration_obligations_test.go","internal/service/runtime_callbacks.go","internal/service/runtime_tasks.go","internal/service/shutdown.go","internal/service/standing_recovery.go","internal/service/standing_recovery_test.go","internal/service/startup_budget.go","internal/service/supervisor_isolation.go","internal/standingrecovery/canonical.go","internal/standingrecovery/canonical_test.go","internal/standingrecovery/detection.go","internal/standingrecovery/maintenance.go","internal/standingrecovery/native_attempt.go","internal/standingrecovery/native_attempt_test.go","internal/standingrecovery/operator_admission.go","internal/standingrecovery/protocol_model_test.go","internal/standingrecovery/recovery.go","internal/standingrecovery/recovery_test.go","internal/standingrecovery/supervisor.go","protocol/operator-v1.schema.json"],"version":"3.18.1","title":"","message":"Merge pull request #133 from rodriveracom/principal/architect-operator-reliability-20260919\n\nArchitect interaction and fenced recovery of commissioned work","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":309,"number":34,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789849603,"updated":1789858339,"started":0,"finished":1789858339,"deploy_to":"","deploy_task":"","commit":"8f0e4beb656bc38fdb62172b2d9bcb25137917d2","branch":"main","rerun_count":0,"ref":"refs/pull/135/merge","refspec":"principal/worker-v2-review-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/135","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":37},"changed_files":[".release/worker-v2-admission.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-20260919/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"Add bounded worker v2 admission and guard transition ownership","message":"Add bounded worker v2 admission and guard transition ownership","timestamp":0,"sender":"matorclawson","author_email":""},{"id":305,"number":33,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789848253,"updated":1789848254,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"c76c985e483d308640ab33f8b1dc93968e2aded0","branch":"main","rerun_count":0,"ref":"refs/pull/133/merge","refspec":"principal/architect-operator-reliability-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/133","reviewed_by":"","reviewed":0,"changed_files":[".release/architect-acquisition-custody-continuation.md",".release/architect-binding-expiry-escalation.md",".release/architect-bootstrap-observation-expiry.md",".release/architect-canonical-facts.md",".release/architect-conversation-reconciliation.md",".release/architect-draft-utf8.md",".release/architect-exceptional-custodian-recovery.md",".release/architect-exceptional-executor.md",".release/architect-input-and-custody.md",".release/architect-missing-response.md",".release/architect-native-acquisition.md",".release/architect-native-bootstrap-proof.md",".release/architect-native-custody-export.md",".release/architect-native-partition-initialization.md",".release/architect-native-window-renewal.md",".release/architect-native-window.md",".release/architect-operator-observation.md",".release/architect-policy-admission.md",".release/architect-process-custody-lock.md",".release/architect-provider-callback-custody.md",".release/architect-recovery-observation.md",".release/architect-retirement-isolation.md",".release/architect-staged-native-recovery.md",".release/architect-stop-incarnation-fence.md",".release/architect-text-observation.md",".release/integrated-recovery-checkpoints.md",".release/isolated-provider-restoration.md",".release/native-provider-continuity.md",".release/provider-observation-isolation.md",".release/restricted-tool-execution.md",".release/standing-recovery-broker.md",".release/supervisor-custody-shutdown.md","cmd/zeo-bootstrap/main.go","cmd/zeo-bootstrap/native_acquire.go","cmd/zeo-bootstrap/native_acquire_observe_test.go","cmd/zeo-bootstrap/native_acquire_test.go","cmd/zeo-bootstrap/native_window.go","cmd/zeo-bootstrap/native_window_test.go","cmd/zeo/architect.go","cmd/zeo/architect_interaction.go","cmd/zeo/architect_interaction_test.go","cmd/zeo/architect_recovery.go","cmd/zeo/architect_recovery_test.go","cmd/zeo/architect_target.go","cmd/zeo/architect_test.go","cmd/zeo/architect_text.go","cmd/zeo/architect_text_test.go","cmd/zeo/ci_native.go","cmd/zeo/ci_native_bootstrap.go","cmd/zeo/main.go","cmd/zeo/principal.go","contracts/contracts_test.go","contracts/organization_attempt.schema.json","contracts/organization_topology_v2.schema.json","docs/acceptance/architect-bootstrap-operational-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/repository-gate.recipe.sh","docs/acceptance/architect-installer-reconciliation-20260918/continue-install.sh","docs/acceptance/architect-integrated-recovery-20260917/5247aeb-remaining-gates.recipe.sh","docs/acceptance/architect-integrated-recovery-20260917/c69ef28-repository-gate.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/5ea50af-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/9a8a8d6-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/administrator-preflight.sh","docs/acceptance/architect-native-integration-20260918/df86b59-darwin-cross-build.recipe.sh","docs/acceptance/architect-native-integration-20260918/df86b59-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/install-acquisition-tools.sh","docs/acceptance/architect-native-window-20260918/administrator-prepare.sh","docs/acceptance/architect-native-window-20260918/continue-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-attached.sh","docs/acceptance/architect-native-window-20260918/continue-guest-console.sh","docs/acceptance/architect-native-window-20260918/continue-guest-key-owners.sh","docs/acceptance/architect-native-window-20260918/continue-guest-quota.sh","docs/acceptance/architect-native-window-20260918/continue-preflight.sh","docs/acceptance/architect-native-window-20260918/continue-provisioned-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-zero.sh","docs/acceptance/architect-native-window-20260918/initialize-partition.sh","docs/acceptance/architect-native-window-20260918/inspect-acquisition-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-agent-window.sh","docs/acceptance/architect-native-window-20260918/inspect-attempt.sh","docs/acceptance/architect-native-window-20260918/inspect-container-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-guest-ssh-key.sh","docs/acceptance/architect-native-window-20260918/inspect-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-diagnostic.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-window.sh","docs/acceptance/architect-native-window-20260918/prepare-guest-console.sh","docs/acceptance/architect-native-window-20260918/prepare-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/renew-disjoint-acquisition.sh","docs/acceptance/architect-native-window-20260918/renew-window.sh","docs/acceptance/architect-native-window-20260918/test-memory-preflight.sh","docs/acceptance/architect-overnight-integration-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-overnight-integration-20260917/install-guest.sh","docs/acceptance/architect-overnight-integration-20260917/install-host.sh","docs/acceptance/architect-overnight-integration-20260917/repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-0a1ba27-repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-darwin-cross-build.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-repository-gate.recipe.sh","docs/architect-execution-boundary.md","docs/architect-integrated-recovery-20260917.md","docs/architect-integrated-recovery-plan-20260917.md","docs/architect-operator-reliability-20260916.md","docs/architect-publication-review-20260919.md","docs/architect-standing-recovery-policy-20260917.md","docs/architect-supervisor-shutdown-20260917.md","docs/models/standing-recovery-protocol.md","internal/bootstraptools/native_acquire.go","internal/bootstraptools/native_acquire_local.go","internal/bootstraptools/native_acquire_local_test.go","internal/bootstraptools/native_acquire_observe.go","internal/bootstraptools/native_acquire_observe_test.go","internal/bootstraptools/native_acquire_supervision.go","internal/bootstraptools/native_acquire_supervision_test.go","internal/bootstraptools/native_acquire_test.go","internal/bootstraptools/native_window_acquisition_effectful.go","internal/bootstraptools/native_window_acquisition_effectful_test.go","internal/bootstraptools/native_window_acquisition_guard_resume.go","internal/bootstraptools/native_window_acquisition_guard_resume_test.go","internal/bootstraptools/native_window_acquisition_resume.go","internal/bootstraptools/native_window_acquisition_resume_test.go","internal/bootstraptools/native_window_agent.go","internal/bootstraptools/native_window_agent_policy.go","internal/bootstraptools/native_window_agent_policy_test.go","internal/bootstraptools/native_window_agent_test.go","internal/bootstraptools/native_window_allocate.go","internal/bootstraptools/native_window_allocate_test.go","internal/bootstraptools/native_window_attached_resume.go","internal/bootstraptools/native_window_backing.go","internal/bootstraptools/native_window_backing_test.go","internal/bootstraptools/native_window_guest.go","internal/bootstraptools/native_window_guest_continue.go","internal/bootstraptools/native_window_guest_continue_test.go","internal/bootstraptools/native_window_guest_key.go","internal/bootstraptools/native_window_guest_key_test.go","internal/bootstraptools/native_window_guest_test.go","internal/bootstraptools/native_window_monitor.go","internal/bootstraptools/native_window_monitor_test.go","internal/bootstraptools/native_window_observe.go","internal/bootstraptools/native_window_partition_guard.go","internal/bootstraptools/native_window_partition_guard_test.go","internal/bootstraptools/native_window_partition_resume.go","internal/bootstraptools/native_window_partition_resume_test.go","internal/bootstraptools/native_window_prepare.go","internal/bootstraptools/native_window_process.go","internal/bootstraptools/native_window_process_test.go","internal/bootstraptools/native_window_reconcile.go","internal/bootstraptools/native_window_reconcile_attached.go","internal/bootstraptools/native_window_reconcile_attached_test.go","internal/bootstraptools/native_window_reconcile_test.go","internal/bootstraptools/native_window_renew.go","internal/bootstraptools/native_window_renew_test.go","internal/bootstraptools/native_window_resume.go","internal/bootstraptools/native_window_resume_test.go","internal/bootstraptools/native_window_ssh.go","internal/bootstraptools/native_window_ssh_reconcile.go","internal/bootstraptools/native_window_ssh_reconcile_test.go","internal/bootstraptools/native_window_ssh_test.go","internal/bootstraptools/native_window_whole.go","internal/bootstraptools/native_window_whole_test.go","internal/bootstraptools/native_window_zero_resume.go","internal/bootstraptools/native_window_zero_resume_test.go","internal/bootstraptools/testdata/native-image-disk9.json","internal/bootstraptools/testdata/native-unpartitioned-disk9.json","internal/bootstraptools/testdata/native-whole-disk9.json","internal/boundedtool/arch_linux_amd64.go","internal/boundedtool/arch_linux_arm64.go","internal/boundedtool/containment_linux.go","internal/boundedtool/containment_other.go","internal/boundedtool/lifecycle_linux_test.go","internal/boundedtool/read.go","internal/boundedtool/runner_linux.go","internal/boundedtool/runner_linux_test.go","internal/boundedtool/types.go","internal/custodianrecovery/admission.go","internal/custodianrecovery/canonical.go","internal/custodianrecovery/offline_approval.go","internal/custodianrecovery/offline_approval_test.go","internal/custodianrecovery/process_continuity_test.go","internal/custodianrecovery/production.go","internal/custodianrecovery/production_combined_test.go","internal/custodianrecovery/production_test.go","internal/custodianrecovery/recovery.go","internal/custodianrecovery/recovery_test.go","internal/lifecycle/allocation_custody_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_test.go","internal/lifecycle/continuity_results.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/incarnation.go","internal/lifecycle/native_continuity_test.go","internal/lifecycle/native_descendant_boundary_test.go","internal/lifecycle/native_stop_boundary_test.go","internal/lifecycle/operator_observation.go","internal/lifecycle/operator_observation_test.go","internal/lifecycle/organization_binding.go","internal/lifecycle/provider_custody.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_shutdown.go","internal/lifecycle/provider_stop_fence_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/restoration_continuity_test.go","internal/lifecycle/rotation.go","internal/lifecycle/rotation_isolation_test.go","internal/lifecycle/store.go","internal/lifecycle/supervision.go","internal/lifecycle/types.go","internal/meetings/inspect_reviews.go","internal/meetings/inspect_reviews_test.go","internal/nativeci/bootstrap_proof.go","internal/nativeci/bootstrap_proof_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/protocol.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/operator/inspect.go","internal/operator/inspect_test.go","internal/operator/operations.go","internal/operator/protocol_test.go","internal/operator/recovery.go","internal/operator/recovery_test.go","internal/operator/store.go","internal/operatorinteraction/reconcile.go","internal/operatorinteraction/reconcile_test.go","internal/operatorinteraction/store.go","internal/operatorinteraction/store_test.go","internal/organization/binding_guard.go","internal/organization/checkpoint_fence.go","internal/organization/inspect_work.go","internal/organization/inspect_work_test.go","internal/organization/organization.go","internal/organization/topology.go","internal/organization/topology_test.go","internal/organization/work.go","internal/outcomes/inspect.go","internal/outcomes/inspect_test.go","internal/outcomes/store.go","internal/relay/exceptional_reconcile.go","internal/service/api.go","internal/service/architect.go","internal/service/architect_authority.go","internal/service/architect_recovery_visibility.go","internal/service/architect_recovery_visibility_test.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/capacity.go","internal/service/coordinator.go","internal/service/endpoint_restore_ownership_test.go","internal/service/expired_binding_continuity_test.go","internal/service/native_recovery_adapter.go","internal/service/native_recovery_adapter_test.go","internal/service/operator.go","internal/service/provider_callback_shutdown_test.go","internal/service/recovery_admission.go","internal/service/recovery_admission_test.go","internal/service/recovery_configuration.go","internal/service/reliability_boundaries_test.go","internal/service/restoration_isolation_test.go","internal/service/restoration_obligations_test.go","internal/service/runtime_callbacks.go","internal/service/runtime_tasks.go","internal/service/shutdown.go","internal/service/standing_recovery.go","internal/service/standing_recovery_test.go","internal/service/startup_budget.go","internal/service/supervisor_isolation.go","internal/standingrecovery/canonical.go","internal/standingrecovery/canonical_test.go","internal/standingrecovery/detection.go","internal/standingrecovery/maintenance.go","internal/standingrecovery/native_attempt.go","internal/standingrecovery/native_attempt_test.go","internal/standingrecovery/operator_admission.go","internal/standingrecovery/protocol_model_test.go","internal/standingrecovery/recovery.go","internal/standingrecovery/recovery_test.go","internal/standingrecovery/supervisor.go","protocol/operator-v1.schema.json"],"pr_draft":true,"version":"3.18.1","title":"Architect interaction and fenced recovery of commissioned work","message":"Architect interaction and fenced recovery of commissioned work","timestamp":0,"sender":"matorclawson","author_email":""},{"id":298,"number":31,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789837914,"updated":1789857990,"started":0,"finished":1789857990,"deploy_to":"","deploy_task":"","commit":"b696be62a61561ee78a5d6e13ffbc6478fc7a31d","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/b696be62a61561ee78a5d6e13ffbc6478fc7a31d","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":35},"changed_files":[".github/workflows/ci-policy-release-v1.yml",".github/workflows/ci.yml",".github/workflows/inference-native-engine-v1.yml",".github/workflows/inference-native-engine-v2.yml",".github/workflows/operator-native.yml",".github/workflows/publish.yml",".github/workflows/runtime-native.yml",".github/workflows/runtime-release-publish-v1.yml",".github/workflows/zeo.yml",".release/ci-woodpecker-gate-v1.md",".woodpecker/runtime-go-v1.yml","CONTRIBUTING.md","README.md","docs/ci-gate.md","docs/ci-migration.md","docs/ci-usage.md","docs/migration/go-only-ci-policy-caller-design-20260912-v3.md","docs/migration/go-only-ci-policy-generation-design-20260912-v1.md","docs/migration/go-only-ci-policy-necessity-audit-20260911-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","internal/cipolicyrelease/migration_test.go","internal/cipolicyrelease/producer_test.go","scripts/ci-ruleset-migrate.sh"],"version":"3.18.1","title":"","message":"Merge pull request #134 from rodriveracom/principal/woodpecker-gate-v1\n\nRetire automatic Actions and retain the App owned Woodpecker gate","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":296,"number":30,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789837689,"updated":1789837690,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"5929a466139177408d1718cd0175ff8320290699","branch":"main","rerun_count":0,"ref":"refs/pull/134/merge","refspec":"principal/woodpecker-gate-v1:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/134","reviewed_by":"","reviewed":0,"changed_files":[".github/workflows/ci-policy-release-v1.yml",".github/workflows/ci.yml",".github/workflows/inference-native-engine-v1.yml",".github/workflows/inference-native-engine-v2.yml",".github/workflows/operator-native.yml",".github/workflows/publish.yml",".github/workflows/runtime-native.yml",".github/workflows/runtime-release-publish-v1.yml",".github/workflows/zeo.yml",".release/ci-woodpecker-gate-v1.md",".woodpecker/runtime-go-v1.yml","CONTRIBUTING.md","README.md","docs/ci-gate.md","docs/ci-migration.md","docs/ci-usage.md","docs/migration/go-only-ci-policy-caller-design-20260912-v3.md","docs/migration/go-only-ci-policy-generation-design-20260912-v1.md","docs/migration/go-only-ci-policy-necessity-audit-20260911-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","internal/cipolicyrelease/migration_test.go","internal/cipolicyrelease/producer_test.go","scripts/ci-ruleset-migrate.sh"],"version":"3.18.1","title":"Retire automatic Actions and retain the App owned Woodpecker gate","message":"Retire automatic Actions and retain the App owned Woodpecker gate","timestamp":0,"sender":"matorclawson","author_email":""},{"id":256,"number":29,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789783125,"updated":1789868332,"started":0,"finished":1789868332,"deploy_to":"","deploy_task":"","commit":"f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":42},"changed_files":[".release/ducktyper-ci-terminal-evidence.md",".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/model.go","internal/localci/recovery.go","internal/localci/runner.go","internal/localci/server_evidence_bound_test.go","internal/localci/server_observer.go","internal/localci/server_policy.go","internal/localci/source_bound_test.go","internal/localci/store.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"Support bounded DuckTyper source custody and a scoped worker service","message":"Support bounded DuckTyper source custody and a scoped worker service","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":253,"number":28,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789782642,"updated":1789848255,"started":0,"finished":1789848255,"deploy_to":"","deploy_task":"","commit":"c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd","branch":"main","rerun_count":0,"ref":"refs/pull/133/merge","refspec":"principal/architect-operator-reliability-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/133","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":33},"changed_files":[".release/architect-acquisition-custody-continuation.md",".release/architect-binding-expiry-escalation.md",".release/architect-bootstrap-observation-expiry.md",".release/architect-canonical-facts.md",".release/architect-conversation-reconciliation.md",".release/architect-draft-utf8.md",".release/architect-exceptional-custodian-recovery.md",".release/architect-exceptional-executor.md",".release/architect-input-and-custody.md",".release/architect-missing-response.md",".release/architect-native-acquisition.md",".release/architect-native-bootstrap-proof.md",".release/architect-native-custody-export.md",".release/architect-native-partition-initialization.md",".release/architect-native-window-renewal.md",".release/architect-native-window.md",".release/architect-operator-observation.md",".release/architect-policy-admission.md",".release/architect-process-custody-lock.md",".release/architect-provider-callback-custody.md",".release/architect-recovery-observation.md",".release/architect-retirement-isolation.md",".release/architect-staged-native-recovery.md",".release/architect-stop-incarnation-fence.md",".release/architect-text-observation.md",".release/integrated-recovery-checkpoints.md",".release/isolated-provider-restoration.md",".release/native-provider-continuity.md",".release/provider-observation-isolation.md",".release/restricted-tool-execution.md",".release/standing-recovery-broker.md",".release/supervisor-custody-shutdown.md","cmd/zeo-bootstrap/main.go","cmd/zeo-bootstrap/native_acquire.go","cmd/zeo-bootstrap/native_acquire_observe_test.go","cmd/zeo-bootstrap/native_acquire_test.go","cmd/zeo-bootstrap/native_window.go","cmd/zeo-bootstrap/native_window_test.go","cmd/zeo/architect.go","cmd/zeo/architect_interaction.go","cmd/zeo/architect_interaction_test.go","cmd/zeo/architect_recovery.go","cmd/zeo/architect_recovery_test.go","cmd/zeo/architect_target.go","cmd/zeo/architect_test.go","cmd/zeo/architect_text.go","cmd/zeo/architect_text_test.go","cmd/zeo/ci_native.go","cmd/zeo/ci_native_bootstrap.go","cmd/zeo/main.go","cmd/zeo/principal.go","contracts/contracts_test.go","contracts/organization_attempt.schema.json","contracts/organization_topology_v2.schema.json","docs/acceptance/architect-bootstrap-operational-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/repository-gate.recipe.sh","docs/acceptance/architect-installer-reconciliation-20260918/continue-install.sh","docs/acceptance/architect-integrated-recovery-20260917/5247aeb-remaining-gates.recipe.sh","docs/acceptance/architect-integrated-recovery-20260917/c69ef28-repository-gate.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/5ea50af-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/9a8a8d6-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/administrator-preflight.sh","docs/acceptance/architect-native-integration-20260918/df86b59-darwin-cross-build.recipe.sh","docs/acceptance/architect-native-integration-20260918/df86b59-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/install-acquisition-tools.sh","docs/acceptance/architect-native-window-20260918/administrator-prepare.sh","docs/acceptance/architect-native-window-20260918/continue-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-attached.sh","docs/acceptance/architect-native-window-20260918/continue-guest-console.sh","docs/acceptance/architect-native-window-20260918/continue-guest-key-owners.sh","docs/acceptance/architect-native-window-20260918/continue-guest-quota.sh","docs/acceptance/architect-native-window-20260918/continue-preflight.sh","docs/acceptance/architect-native-window-20260918/continue-provisioned-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-zero.sh","docs/acceptance/architect-native-window-20260918/initialize-partition.sh","docs/acceptance/architect-native-window-20260918/inspect-acquisition-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-agent-window.sh","docs/acceptance/architect-native-window-20260918/inspect-attempt.sh","docs/acceptance/architect-native-window-20260918/inspect-container-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-guest-ssh-key.sh","docs/acceptance/architect-native-window-20260918/inspect-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-diagnostic.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-window.sh","docs/acceptance/architect-native-window-20260918/prepare-guest-console.sh","docs/acceptance/architect-native-window-20260918/prepare-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/renew-disjoint-acquisition.sh","docs/acceptance/architect-native-window-20260918/renew-window.sh","docs/acceptance/architect-native-window-20260918/test-memory-preflight.sh","docs/acceptance/architect-overnight-integration-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-overnight-integration-20260917/install-guest.sh","docs/acceptance/architect-overnight-integration-20260917/install-host.sh","docs/acceptance/architect-overnight-integration-20260917/repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-0a1ba27-repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-darwin-cross-build.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-repository-gate.recipe.sh","docs/architect-execution-boundary.md","docs/architect-integrated-recovery-20260917.md","docs/architect-integrated-recovery-plan-20260917.md","docs/architect-operator-reliability-20260916.md","docs/architect-publication-review-20260919.md","docs/architect-standing-recovery-policy-20260917.md","docs/architect-supervisor-shutdown-20260917.md","docs/models/standing-recovery-protocol.md","internal/bootstraptools/native_acquire.go","internal/bootstraptools/native_acquire_local.go","internal/bootstraptools/native_acquire_local_test.go","internal/bootstraptools/native_acquire_observe.go","internal/bootstraptools/native_acquire_observe_test.go","internal/bootstraptools/native_acquire_supervision.go","internal/bootstraptools/native_acquire_supervision_test.go","internal/bootstraptools/native_acquire_test.go","internal/bootstraptools/native_window_acquisition_effectful.go","internal/bootstraptools/native_window_acquisition_effectful_test.go","internal/bootstraptools/native_window_acquisition_guard_resume.go","internal/bootstraptools/native_window_acquisition_guard_resume_test.go","internal/bootstraptools/native_window_acquisition_resume.go","internal/bootstraptools/native_window_acquisition_resume_test.go","internal/bootstraptools/native_window_agent.go","internal/bootstraptools/native_window_agent_policy.go","internal/bootstraptools/native_window_agent_policy_test.go","internal/bootstraptools/native_window_agent_test.go","internal/bootstraptools/native_window_allocate.go","internal/bootstraptools/native_window_allocate_test.go","internal/bootstraptools/native_window_attached_resume.go","internal/bootstraptools/native_window_backing.go","internal/bootstraptools/native_window_backing_test.go","internal/bootstraptools/native_window_guest.go","internal/bootstraptools/native_window_guest_continue.go","internal/bootstraptools/native_window_guest_continue_test.go","internal/bootstraptools/native_window_guest_key.go","internal/bootstraptools/native_window_guest_key_test.go","internal/bootstraptools/native_window_guest_test.go","internal/bootstraptools/native_window_monitor.go","internal/bootstraptools/native_window_monitor_test.go","internal/bootstraptools/native_window_observe.go","internal/bootstraptools/native_window_partition_guard.go","internal/bootstraptools/native_window_partition_guard_test.go","internal/bootstraptools/native_window_partition_resume.go","internal/bootstraptools/native_window_partition_resume_test.go","internal/bootstraptools/native_window_prepare.go","internal/bootstraptools/native_window_process.go","internal/bootstraptools/native_window_process_test.go","internal/bootstraptools/native_window_reconcile.go","internal/bootstraptools/native_window_reconcile_attached.go","internal/bootstraptools/native_window_reconcile_attached_test.go","internal/bootstraptools/native_window_reconcile_test.go","internal/bootstraptools/native_window_renew.go","internal/bootstraptools/native_window_renew_test.go","internal/bootstraptools/native_window_resume.go","internal/bootstraptools/native_window_resume_test.go","internal/bootstraptools/native_window_ssh.go","internal/bootstraptools/native_window_ssh_reconcile.go","internal/bootstraptools/native_window_ssh_reconcile_test.go","internal/bootstraptools/native_window_ssh_test.go","internal/bootstraptools/native_window_whole.go","internal/bootstraptools/native_window_whole_test.go","internal/bootstraptools/native_window_zero_resume.go","internal/bootstraptools/native_window_zero_resume_test.go","internal/bootstraptools/testdata/native-image-disk9.json","internal/bootstraptools/testdata/native-unpartitioned-disk9.json","internal/bootstraptools/testdata/native-whole-disk9.json","internal/boundedtool/arch_linux_amd64.go","internal/boundedtool/arch_linux_arm64.go","internal/boundedtool/containment_linux.go","internal/boundedtool/containment_other.go","internal/boundedtool/lifecycle_linux_test.go","internal/boundedtool/read.go","internal/boundedtool/runner_linux.go","internal/boundedtool/runner_linux_test.go","internal/boundedtool/types.go","internal/custodianrecovery/admission.go","internal/custodianrecovery/canonical.go","internal/custodianrecovery/offline_approval.go","internal/custodianrecovery/offline_approval_test.go","internal/custodianrecovery/process_continuity_test.go","internal/custodianrecovery/production.go","internal/custodianrecovery/production_combined_test.go","internal/custodianrecovery/production_test.go","internal/custodianrecovery/recovery.go","internal/custodianrecovery/recovery_test.go","internal/lifecycle/allocation_custody_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_test.go","internal/lifecycle/continuity_results.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/incarnation.go","internal/lifecycle/native_continuity_test.go","internal/lifecycle/native_descendant_boundary_test.go","internal/lifecycle/native_stop_boundary_test.go","internal/lifecycle/operator_observation.go","internal/lifecycle/operator_observation_test.go","internal/lifecycle/organization_binding.go","internal/lifecycle/provider_custody.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_shutdown.go","internal/lifecycle/provider_stop_fence_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/restoration_continuity_test.go","internal/lifecycle/rotation.go","internal/lifecycle/rotation_isolation_test.go","internal/lifecycle/store.go","internal/lifecycle/supervision.go","internal/lifecycle/types.go","internal/meetings/inspect_reviews.go","internal/meetings/inspect_reviews_test.go","internal/nativeci/bootstrap_proof.go","internal/nativeci/bootstrap_proof_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/protocol.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/operator/inspect.go","internal/operator/inspect_test.go","internal/operator/operations.go","internal/operator/protocol_test.go","internal/operator/recovery.go","internal/operator/recovery_test.go","internal/operator/store.go","internal/operatorinteraction/reconcile.go","internal/operatorinteraction/reconcile_test.go","internal/operatorinteraction/store.go","internal/operatorinteraction/store_test.go","internal/organization/binding_guard.go","internal/organization/checkpoint_fence.go","internal/organization/inspect_work.go","internal/organization/inspect_work_test.go","internal/organization/organization.go","internal/organization/topology.go","internal/organization/topology_test.go","internal/organization/work.go","internal/outcomes/inspect.go","internal/outcomes/inspect_test.go","internal/outcomes/store.go","internal/relay/exceptional_reconcile.go","internal/service/api.go","internal/service/architect.go","internal/service/architect_authority.go","internal/service/architect_recovery_visibility.go","internal/service/architect_recovery_visibility_test.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/capacity.go","internal/service/coordinator.go","internal/service/endpoint_restore_ownership_test.go","internal/service/expired_binding_continuity_test.go","internal/service/native_recovery_adapter.go","internal/service/native_recovery_adapter_test.go","internal/service/operator.go","internal/service/provider_callback_shutdown_test.go","internal/service/recovery_admission.go","internal/service/recovery_admission_test.go","internal/service/recovery_configuration.go","internal/service/reliability_boundaries_test.go","internal/service/restoration_isolation_test.go","internal/service/restoration_obligations_test.go","internal/service/runtime_callbacks.go","internal/service/runtime_tasks.go","internal/service/shutdown.go","internal/service/standing_recovery.go","internal/service/standing_recovery_test.go","internal/service/startup_budget.go","internal/service/supervisor_isolation.go","internal/standingrecovery/canonical.go","internal/standingrecovery/canonical_test.go","internal/standingrecovery/detection.go","internal/standingrecovery/maintenance.go","internal/standingrecovery/native_attempt.go","internal/standingrecovery/native_attempt_test.go","internal/standingrecovery/operator_admission.go","internal/standingrecovery/protocol_model_test.go","internal/standingrecovery/recovery.go","internal/standingrecovery/recovery_test.go","internal/standingrecovery/supervisor.go","protocol/operator-v1.schema.json"],"pr_draft":true,"version":"3.18.1","title":"Architect interaction and fenced recovery of commissioned work","message":"Architect interaction and fenced recovery of commissioned work","timestamp":0,"sender":"matorclawson","author_email":""},{"id":247,"number":27,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789780405,"updated":1789783126,"started":0,"finished":1789783126,"deploy_to":"","deploy_task":"","commit":"997047cf901da898ceccc1a478e9542a553f2f69","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":29},"changed_files":[".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/source_bound_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go"],"pr_draft":true,"version":"3.18.1","title":"Share the fleet source limit across CI receipt executors","message":"Share the fleet source limit across CI receipt executors","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":242,"number":26,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789779048,"updated":1789780407,"started":0,"finished":1789780407,"deploy_to":"","deploy_task":"","commit":"23c5c2e49dc2698d37a8e240ae6cf02707da093d","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":27},"changed_files":[".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/source_bound_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go"],"pr_draft":true,"version":"3.18.1","title":"Share the fleet source limit across CI receipt executors","message":"Share the fleet source limit across CI receipt executors","timestamp":0,"sender":"rodriveracom","author_email":""},{"id":241,"number":25,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789778663,"updated":1789779050,"started":0,"finished":1789779050,"deploy_to":"","deploy_task":"","commit":"b5ceb9ae21ca984cdd14b6f2d3336db476cce388","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":26},"changed_files":[".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/source_bound_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go"],"pr_draft":true,"version":"3.18.1","title":"Share the fleet source limit across CI receipt executors","message":"Share the fleet source limit across CI receipt executors","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":170,"number":24,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789549529,"updated":1789549530,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"8305fd3cd3a5dfa47e7385b75e4c9531bc43f132","branch":"main","rerun_count":0,"ref":"refs/pull/131/merge","refspec":"principal/sow43-delivery-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/131","reviewed_by":"","reviewed":0,"changed_files":["cmd/zeo/ci_worker.go","docs/sow43-worker-transition-20260916.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","message":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","timestamp":0,"sender":"rodriveracom","author_email":""},{"id":168,"number":23,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789524292,"updated":1789549531,"started":0,"finished":1789549531,"deploy_to":"","deploy_task":"","commit":"aa7c028690a56e54838ccdb46c65424f6d371458","branch":"main","rerun_count":0,"ref":"refs/pull/131/merge","refspec":"principal/sow43-delivery-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/131","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":24},"changed_files":["cmd/zeo/ci_worker.go","docs/sow43-worker-transition-20260916.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","message":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":166,"number":22,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789523802,"updated":1789837916,"started":0,"finished":1789837916,"deploy_to":"","deploy_task":"","commit":"df65a6c714497e45f1b7b7ed8f25824173de0caa","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/df65a6c714497e45f1b7b7ed8f25824173de0caa","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":31},"changed_files":["cmd/zeo/actor_outcome.go","docs/operator-overnight-window-20260916.md","internal/lifecycle/outcome_window.go","internal/lifecycle/outcome_window_test.go","internal/lifecycle/types.go","internal/service/outcome_admission.go","internal/service/overnight_admission_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #130 from rodriveracom/principal/overnight-window-20260916\n\nSupport an explicit eight-hour Operator outcome window bounded by ownership","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":164,"number":21,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789523733,"updated":1789523734,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"37b08d196854e115df864690c56141cfa83ee695","branch":"main","rerun_count":0,"ref":"refs/pull/130/merge","refspec":"principal/overnight-window-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/130","reviewed_by":"","reviewed":0,"changed_files":["cmd/zeo/actor_outcome.go","docs/operator-overnight-window-20260916.md","internal/lifecycle/outcome_window.go","internal/lifecycle/outcome_window_test.go","internal/lifecycle/types.go","internal/service/outcome_admission.go","internal/service/overnight_admission_test.go"],"version":"3.18.1","title":"Support an explicit eight-hour Operator outcome window bounded by ownership","message":"Support an explicit eight-hour Operator outcome window bounded by ownership","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":161,"number":20,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789521614,"updated":1789523803,"started":0,"finished":1789523803,"deploy_to":"","deploy_task":"","commit":"b16135b35c7b667d8ab77ef5e3f2fc9693d1d148","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/b16135b35c7b667d8ab77ef5e3f2fc9693d1d148","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":22},"changed_files":["cmd/zeo/actor_outcome.go","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_rotation_reconcile.go","cmd/zeo/principal_rotation_reconcile_test.go","cmd/zeo/principal_test.go","docs/operator-console-rotation-recovery-20260916.md","docs/operator-execution-continuity-20260916.md","internal/capabilities/capabilities.go","internal/capabilities/dispatch_test.go","internal/lifecycle/claude.go","internal/lifecycle/continuity_results.go","internal/lifecycle/continuity_results_test.go","internal/lifecycle/controller.go","internal/lifecycle/controller_test.go","internal/lifecycle/outcome_dispatch.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/relay/authority.go","internal/relay/rotation_reconcile.go","internal/relay/rotation_reconcile_test.go","internal/service/coordinator.go","internal/service/outcome_admission.go","internal/service/outcome_admission_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #129 from rodriveracom/principal/coordinator-continuity-20260916\n\nCoordinator continuity: outcome dispatch admission, receipt compatibility, late-result retention, relay rotation reconcile","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":160,"number":19,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789520886,"updated":1789520887,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"313ce860ee7af995c5571d91dbd0ba68f89db9f2","branch":"main","rerun_count":0,"ref":"refs/pull/129/merge","refspec":"principal/coordinator-continuity-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/129","reviewed_by":"","reviewed":0,"changed_files":["cmd/zeo/actor_outcome.go","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_rotation_reconcile.go","cmd/zeo/principal_rotation_reconcile_test.go","cmd/zeo/principal_test.go","docs/operator-console-rotation-recovery-20260916.md","docs/operator-execution-continuity-20260916.md","internal/capabilities/capabilities.go","internal/capabilities/dispatch_test.go","internal/lifecycle/claude.go","internal/lifecycle/continuity_results.go","internal/lifecycle/continuity_results_test.go","internal/lifecycle/controller.go","internal/lifecycle/controller_test.go","internal/lifecycle/outcome_dispatch.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/relay/authority.go","internal/relay/rotation_reconcile.go","internal/relay/rotation_reconcile_test.go","internal/service/coordinator.go","internal/service/outcome_admission.go","internal/service/outcome_admission_test.go"],"version":"3.18.1","title":"Coordinator continuity: outcome dispatch admission, receipt compatibility, late-result retention, relay rotation reconcile","message":"Coordinator continuity: outcome dispatch admission, receipt compatibility, late-result retention, relay rotation reconcile","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":156,"number":18,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789504252,"updated":1789504253,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"3dc26342612bc92d614b0280571d2d573ab053c0","branch":"main","rerun_count":0,"ref":"refs/pull/128/merge","refspec":"principal/console-terminal-v6b-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/128","reviewed_by":"","reviewed":0,"changed_files":[".release/console-receipt-repair.md","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_console_terminal_darwin.go","cmd/zeo/principal_console_terminal_other.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_console_ui.go","cmd/zeo/principal_console_ui_test.go","internal/lifecycle/actor_receipt_frame.go","internal/lifecycle/claude.go","internal/lifecycle/console_repair_contract_test.go","internal/lifecycle/console_repair_test.go"],"version":"3.18.1","title":"Deliver console terminal V4-V6 repairs for review","message":"Deliver console terminal V4-V6 repairs for review","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":153,"number":17,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789503776,"updated":1789503778,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"52f7d2601ef49dbbb80245812fbe58055892508c","branch":"main","rerun_count":0,"ref":"refs/pull/127/merge","refspec":"principal/console-terminal-v6-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/127","reviewed_by":"","reviewed":0,"changed_files":[".release/console-receipt-repair.md","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_console_terminal_darwin.go","cmd/zeo/principal_console_terminal_other.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_console_ui.go","cmd/zeo/principal_console_ui_test.go","internal/lifecycle/actor_receipt_frame.go","internal/lifecycle/claude.go","internal/lifecycle/console_repair_contract_test.go","internal/lifecycle/console_repair_test.go"],"version":"3.18.1","title":"Deliver console terminal V4-V6 repairs for review","message":"Deliver console terminal V4-V6 repairs for review","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":151,"number":16,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789500486,"updated":1789521616,"started":0,"finished":1789521616,"deploy_to":"","deploy_task":"","commit":"20a700143d41f3f24a98302a71dd783aa04948d5","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/20a700143d41f3f24a98302a71dd783aa04948d5","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":20},"changed_files":[".release/principal-live-succession.md","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_stop.go","cmd/zeo/principal_test.go","internal/lifecycle/actor_text_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/controller.go","internal/lifecycle/store.go","internal/lifecycle/types.go"],"version":"3.18.1","title":"","message":"Merge pull request #126 from rodriveracom/principal/runtime-succession-20260915\n\nSupport live Principal succession through the managed terminal","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":149,"number":15,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789497266,"updated":1789497267,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"1d27a904e29607d274f7db4ece9505ee361738e1","branch":"main","rerun_count":0,"ref":"refs/pull/126/merge","refspec":"principal/runtime-succession-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/126","reviewed_by":"","reviewed":0,"changed_files":[".release/principal-live-succession.md","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_stop.go","cmd/zeo/principal_test.go","internal/lifecycle/actor_text_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/controller.go","internal/lifecycle/store.go","internal/lifecycle/types.go"],"version":"3.18.1","title":"Support live Principal succession through the managed terminal","message":"Support live Principal succession through the managed terminal","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":146,"number":14,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789489806,"updated":1789497268,"started":0,"finished":1789497268,"deploy_to":"","deploy_task":"","commit":"3821f79fe6c79f4b6d85a9d3b40e411b12b1f7e4","branch":"main","rerun_count":0,"ref":"refs/pull/126/merge","refspec":"principal/runtime-succession-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/126","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":15},"changed_files":[".release/principal-live-succession.md","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_stop.go","cmd/zeo/principal_test.go"],"version":"3.18.1","title":"Support live Principal succession through the managed terminal","message":"Support live Principal succession through the managed terminal","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":143,"number":13,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789484353,"updated":1789500487,"started":0,"finished":1789500487,"deploy_to":"","deploy_task":"","commit":"6d4e9c053bd430f0725bbfab8d2fe773f306b23c","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/6d4e9c053bd430f0725bbfab8d2fe773f306b23c","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":16},"changed_files":[".release/native-custody-and-ci-diagnostics.md","cmd/zeo/ci_native.go","cmd/zeo/ci_native_custody.go","internal/delivery/github_client.go","internal/delivery/token_exchange_diagnostic_test.go","internal/nativeci/custody_offline.go","internal/nativeci/custody_offline_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/runtimecutover/crash_recovery_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #125 from rodriveracom/master/runtime-woodpecker-20260914\n\nComplete native custody tools and repair CI qualification timing","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":140,"number":12,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789483215,"updated":1789483217,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"dae4a6dc518a35fb21e09f251923ae83054db611","branch":"main","rerun_count":0,"ref":"refs/pull/125/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/125","reviewed_by":"","reviewed":0,"changed_files":[".release/native-custody-and-ci-diagnostics.md","cmd/zeo/ci_native.go","cmd/zeo/ci_native_custody.go","internal/delivery/github_client.go","internal/delivery/token_exchange_diagnostic_test.go","internal/nativeci/custody_offline.go","internal/nativeci/custody_offline_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/runtimecutover/crash_recovery_test.go"],"version":"3.18.1","title":"Complete native custody tools and repair CI qualification timing","message":"Complete native custody tools and repair CI qualification timing","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":137,"number":11,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789482061,"updated":1789484355,"started":0,"finished":1789484355,"deploy_to":"","deploy_task":"","commit":"23f608f071ecc2d76c52e730a91afb99232d1b59","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/23f608f071ecc2d76c52e730a91afb99232d1b59","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":13},"changed_files":[".github/workflows/inference-native-engine-v2.yml",".release/codex-expired-status-transport.md",".release/codex-queued-acknowledgment.md",".release/durable-inference-outcomes.md",".release/empty-evidence-refusal-proof.md",".release/evidence-assessment-guidance.md",".release/evidence-bounded-thinking-profile.md",".release/evidence-qwen-sampling-profile.md",".release/evidence-rationale-before-assessment.md",".release/evidence-rejected-turn-queue-recovery.md",".release/evidence-source-citation-bounds.md",".release/inference-bounded-qualification-generations.md",".release/inference-codex-command-serialization.md",".release/inference-codex-malformed-receipt.md",".release/inference-codex-poll-fence.md",".release/inference-host-memory-bytes.md",".release/inference-host-revocation-command.md",".release/inference-job-filesystem-boundary.md",".release/inference-literal-claim-guidance.md",".release/inference-metal-aggregate-accounting.md",".release/inference-native-metal-custody.md",".release/inference-outcome-path-boundary.md",".release/inference-private-endpoint-retirement.md",".release/inference-profile-backend.md",".release/inference-qualified-output-request.md",".release/inference-resource-profile-binding.md",".release/inference-resource-reservations.md",".release/inference-resource-restart-proof.md",".release/inference-retirement-canonical-proof.md",".release/inference-scheduled-observation.md",".release/inference-shared-host-pool.md",".release/qwen35-research-model.md",".release/qwen35-sampling-comparison.md",".release/staged-recovery-boundary-test.md",".release/uncached-model-validation.md","cmd/zeo/inference.go","cmd/zeo/inference_revoke_test.go","cmd/zeo/main.go","internal/evidencemap/assessment_guidance.go","internal/evidencemap/map.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/evidence_citations.go","internal/inferenceadapter/evidence_citations_test.go","internal/inferenceadapter/evidence_empty_test.go","internal/inferenceadapter/evidence_format.go","internal/inferenceadapter/evidence_format_test.go","internal/inferenceadapter/evidence_qwen35_sampling_test.go","internal/inferenceadapter/evidence_reasoning_test.go","internal/inferenceadapter/evidence_sampling.go","internal/inferenceadapter/evidence_sampling_test.go","internal/inferenceadapter/response.go","internal/lifecycle/codex.go","internal/lifecycle/codex_dispatch.go","internal/lifecycle/codex_dispatch_test.go","internal/lifecycle/codex_expired_status_test.go","internal/lifecycle/codex_poll_fence_test.go","internal/lifecycle/codex_queue_timer_test.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_terminal_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_backend.go","internal/lifecycle/evidence_backend_test.go","internal/lifecycle/evidence_canary_capacity.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_test.go","internal/lifecycle/evidence_host_memory.go","internal/lifecycle/evidence_host_memory_test.go","internal/lifecycle/evidence_host_pool.go","internal/lifecycle/evidence_host_pool_test.go","internal/lifecycle/evidence_job_path_test.go","internal/lifecycle/evidence_metal_host_test.go","internal/lifecycle/evidence_model_policy.go","internal/lifecycle/evidence_model_policy_test.go","internal/lifecycle/evidence_observation.go","internal/lifecycle/evidence_observation_test.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_qwen35_sampling_test.go","internal/lifecycle/evidence_read_darwin.go","internal/lifecycle/evidence_read_linux.go","internal/lifecycle/evidence_read_test.go","internal/lifecycle/evidence_reasoning.go","internal/lifecycle/evidence_reasoning_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_resources_test.go","internal/lifecycle/evidence_sampling_test.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_schedule_test.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/malformed_receipt.go","internal/lifecycle/malformed_receipt_test.go","internal/lifecycle/staffing_resource.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/runtimecutover/crash_recovery_test.go","internal/service/coordinator.go"],"version":"3.18.1","title":"","message":"Merge pull request #123 from rodriveracom/master/runtime-inference-routine-20260913\n\nAdd bounded local inference operation and actor consumption","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":134,"number":10,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789481836,"updated":1789481837,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"60e10dc8acaa096086dbc8210a53922fe555826c","branch":"main","rerun_count":0,"ref":"refs/pull/123/merge","refspec":"master/runtime-inference-routine-20260913:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/123","reviewed_by":"","reviewed":0,"changed_files":[".github/workflows/inference-native-engine-v2.yml",".release/codex-expired-status-transport.md",".release/codex-queued-acknowledgment.md",".release/durable-inference-outcomes.md",".release/empty-evidence-refusal-proof.md",".release/evidence-assessment-guidance.md",".release/evidence-bounded-thinking-profile.md",".release/evidence-qwen-sampling-profile.md",".release/evidence-rationale-before-assessment.md",".release/evidence-rejected-turn-queue-recovery.md",".release/evidence-source-citation-bounds.md",".release/inference-bounded-qualification-generations.md",".release/inference-codex-command-serialization.md",".release/inference-codex-malformed-receipt.md",".release/inference-codex-poll-fence.md",".release/inference-host-memory-bytes.md",".release/inference-host-revocation-command.md",".release/inference-job-filesystem-boundary.md",".release/inference-literal-claim-guidance.md",".release/inference-metal-aggregate-accounting.md",".release/inference-native-metal-custody.md",".release/inference-outcome-path-boundary.md",".release/inference-private-endpoint-retirement.md",".release/inference-profile-backend.md",".release/inference-qualified-output-request.md",".release/inference-resource-profile-binding.md",".release/inference-resource-reservations.md",".release/inference-resource-restart-proof.md",".release/inference-retirement-canonical-proof.md",".release/inference-scheduled-observation.md",".release/inference-shared-host-pool.md",".release/qwen35-research-model.md",".release/qwen35-sampling-comparison.md",".release/staged-recovery-boundary-test.md",".release/uncached-model-validation.md","cmd/zeo/inference.go","cmd/zeo/inference_revoke_test.go","cmd/zeo/main.go","internal/evidencemap/assessment_guidance.go","internal/evidencemap/map.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/evidence_citations.go","internal/inferenceadapter/evidence_citations_test.go","internal/inferenceadapter/evidence_empty_test.go","internal/inferenceadapter/evidence_format.go","internal/inferenceadapter/evidence_format_test.go","internal/inferenceadapter/evidence_qwen35_sampling_test.go","internal/inferenceadapter/evidence_reasoning_test.go","internal/inferenceadapter/evidence_sampling.go","internal/inferenceadapter/evidence_sampling_test.go","internal/inferenceadapter/response.go","internal/lifecycle/codex.go","internal/lifecycle/codex_dispatch.go","internal/lifecycle/codex_dispatch_test.go","internal/lifecycle/codex_expired_status_test.go","internal/lifecycle/codex_poll_fence_test.go","internal/lifecycle/codex_queue_timer_test.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_terminal_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_backend.go","internal/lifecycle/evidence_backend_test.go","internal/lifecycle/evidence_canary_capacity.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_test.go","internal/lifecycle/evidence_host_memory.go","internal/lifecycle/evidence_host_memory_test.go","internal/lifecycle/evidence_host_pool.go","internal/lifecycle/evidence_host_pool_test.go","internal/lifecycle/evidence_job_path_test.go","internal/lifecycle/evidence_metal_host_test.go","internal/lifecycle/evidence_model_policy.go","internal/lifecycle/evidence_model_policy_test.go","internal/lifecycle/evidence_observation.go","internal/lifecycle/evidence_observation_test.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_qwen35_sampling_test.go","internal/lifecycle/evidence_read_darwin.go","internal/lifecycle/evidence_read_linux.go","internal/lifecycle/evidence_read_test.go","internal/lifecycle/evidence_reasoning.go","internal/lifecycle/evidence_reasoning_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_resources_test.go","internal/lifecycle/evidence_sampling_test.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_schedule_test.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/malformed_receipt.go","internal/lifecycle/malformed_receipt_test.go","internal/lifecycle/staffing_resource.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/runtimecutover/crash_recovery_test.go","internal/service/coordinator.go"],"version":"3.18.1","title":"Add bounded local inference operation and actor consumption","message":"Add bounded local inference operation and actor consumption","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":133,"number":9,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789481421,"updated":1789482063,"started":0,"finished":1789482063,"deploy_to":"","deploy_task":"","commit":"0b3d64ff31fd61c6abf04150114c12c8f270441b","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/0b3d64ff31fd61c6abf04150114c12c8f270441b","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":11},"changed_files":[".github/workflows/operator-native.yml",".release/go-only-branch-reconciliation-20260912.md","Makefile","app/Operator/OperatorCalendarRecording.swift","app/Operator/OperatorCapturedSource.swift","app/Operator/OperatorControls.swift","app/Operator/OperatorDocument.swift","app/Operator/OperatorDocumentAssets.swift","app/Operator/OperatorDocumentExport.swift","app/Operator/OperatorDocumentStore.swift","app/Operator/OperatorLocalCapabilities.swift","app/Operator/OperatorMeetingCapture.swift","app/Operator/OperatorMeetingSession.swift","app/Operator/OperatorPromotionBodies.swift","app/Operator/OperatorPromotionExecutor.swift","app/Operator/OperatorPromotionGateway.swift","app/Operator/OperatorPromotionNativeHistory.swift","app/Operator/OperatorPromotionPlan.swift","app/Operator/OperatorPromotionPreview.swift","app/Operator/OperatorPromotionRecoveryStatus.swift","app/Operator/OperatorPromotionUndo.swift","app/Operator/OperatorPromotionUndoUI.swift","app/Operator/OperatorRecordingContext.swift","app/Operator/OperatorRecordingExcerpt.swift","app/Operator/OperatorRecordingPlayer.swift","app/Operator/OperatorRichAttachments.swift","app/Operator/OperatorRichEditor.swift","app/Operator/OperatorShell.swift","app/Operator/OperatorSourceActions.swift","app/Operator/OperatorSourceGateway.swift","app/Operator/OperatorSourceResolution.swift","app/Operator/OperatorSourceSelection.swift","app/Operator/OperatorSummaryInsertion.swift","app/Operator/OperatorTaskLinks.swift","app/Operator/OperatorTranscriptCorrection.swift","app/Operator/OperatorTranscriptCorrectionField.swift","app/Operator/OperatorTranscriptReview.swift","app/Operator/OperatorWorkViews.swift","app/Operator/OperatorWorkspace.swift","app/Operator/OperatorWorkspaceMigration.swift","app/Operator/OperatorWorkspaceViews.swift","app/Operator/OperatorWritingCapture.swift","app/Operator/OperatorWritingClipboard.swift","app/Operator/OperatorWritingDictation.swift","app/Operator/OperatorWritingGateway.swift","app/Operator/OperatorWritingPromotion.swift","app/Operator/OperatorWritingSource.swift","app/Operator/OperatorWritingSync.swift","app/Operator/test-legacy-writing-v1.sh","app/Operator/test-legacy-writing-v2.sh","app/Operator/test-summary-insertion-v1.sh","app/Operator/test-summary-insertion-v2.sh","app/Operator/test-summary-insertion-v3.sh","app/Operator/test-writing-dictation-v1.sh","app/Operator/test-writing-dictation-v2.sh","app/OperatorTests/OperatorCaptureTests.swift","app/OperatorTests/OperatorDocumentTests.swift","app/OperatorTests/OperatorLegacyWritingIntegrationTests.swift","app/OperatorTests/OperatorMeetingSessionTests.swift","app/OperatorTests/OperatorMeetingTranscriptionSessionTests.swift","app/OperatorTests/OperatorPromotionIntegrationTests.swift","app/OperatorTests/OperatorPromotionTests.swift","app/OperatorTests/OperatorSourceGatewayTests.swift","app/OperatorTests/OperatorSourceTests.swift","app/OperatorTests/OperatorSummaryInsertionTests.swift","app/OperatorTests/OperatorTranscriptCorrectionFieldTests.swift","app/OperatorTests/OperatorWorkspaceMigrationTests.swift","app/OperatorTests/OperatorWorkspaceTests.swift","app/OperatorTests/OperatorWritingDictationTests.swift","app/Support/InstallerLayout.swift","app/Support/InstallerLayoutTests.swift","app/Support/test-installer-layout-venues-v1.sh","app/Support/test-installer-layout-venues-v2.sh","app/ZEOPlayground/Meeting/LiveSpeechTranscriber.swift","app/ZEOPlayground/Meeting/LocalRecordingTranscriber.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudio.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudioFile.swift","app/ZEOPlayground/Meeting/MeetingArchivedTranscriber.swift","app/ZEOPlayground/Meeting/MeetingAudioArchive.swift","app/ZEOPlayground/Meeting/MeetingAudioPlayback.swift","app/ZEOPlayground/Meeting/MeetingCapture.swift","app/ZEOPlayground/Meeting/MeetingFinalization.swift","app/ZEOPlayground/Meeting/MeetingLiveTranscriptionRelay.swift","app/ZEOPlayground/Meeting/MeetingRecord.swift","app/ZEOPlayground/Meeting/MeetingStore.swift","app/ZEOPlayground/Meeting/MeetingSummary.swift","app/ZEOPlayground/Meeting/MeetingSummaryRuntime.swift","app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift","app/ZEOPlayground/Meeting/MeetingTranscriptWriter.swift","app/ZEOPlayground/Meeting/MeetingTranscriptionJob.swift","app/ZEOPlayground/Voice/VoiceCapture.swift","app/ZEOPlayground/test-live-speech-transcriber-v2.sh","app/ZEOPlayground/test-local-summary-v3.sh","app/ZEOPlayground/test-playground-v14.sh","app/ZEOPlayground/test-recording-transcriber-v3.sh","app/ZEOPlaygroundTests/LiveSpeechTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingArchivedAudioTests.swift","app/ZEOPlaygroundTests/MeetingArchivedTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingAudioArchiveTests.swift","app/ZEOPlaygroundTests/MeetingAudioPlaybackTests.swift","app/ZEOPlaygroundTests/MeetingFinalizationTests.swift","app/ZEOPlaygroundTests/MeetingImportTests.swift","app/ZEOPlaygroundTests/MeetingStartupTests.swift","app/ZEOPlaygroundTests/MeetingStoreTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptVersionTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptWriterTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptionJobTests.swift","app/ZEOPlaygroundTests/RecordingCompanionTests.swift","app/ZEOPlaygroundTests/VoiceCaptureLifecycleTests.swift","docs/migration/installer-layout-abi-review-20260912-v1.md","docs/migration/installer-layout-abi-review-20260912-v2.md","docs/migration/installer-layout-abi-review-20260912-v3.md","docs/migration/installer-layout-abi-review-20260912-v4.md","docs/migration/installer-layout-abi-review-20260912-v5.md","docs/migration/installer-layout-abi-review-20260912-v6.md","docs/migration/installer-layout-abi-review-20260912-v7.md","docs/migration/installer-layout-abi-review-20260912-v8.md","docs/migration/installer-layout-swift-sdk-20260912-v1.md","docs/migration/installer-layout-swift-sdk-20260912-v2.md","docs/migration/installer-layout-swift-sdk-20260912-v3.md","docs/migration/installer-layout-swift-sdk-20260912-v4.md","docs/migration/installer-layout-swift-sdk-20260912-v5.md","docs/migration/installer-layout-swift-sdk-20260912-v6.md","docs/migration/internal-operations-integration-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v2.md","docs/migration/internal-operations-integration-review-20260912-v3.md","docs/migration/internal-operations-renderer-prerequisite-20260912-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","docs/migration/operator-shell-expression-decomposition-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v2.md"],"version":"3.18.1","title":"","message":"Merge pull request #113 from rodriveracom/principal/runtime-go-only-reconciliation-20260912-v2\n\nIntegrate Swift app workflows and qualify the native installer","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":131,"number":8,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789481188,"updated":1789481189,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"b669ecefdfc19066f764acaa3eb0fb24d08456a9","branch":"main","rerun_count":0,"ref":"refs/pull/113/merge","refspec":"principal/runtime-go-only-reconciliation-20260912-v2:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/113","reviewed_by":"","reviewed":0,"changed_files":[".github/workflows/operator-native.yml",".release/go-only-branch-reconciliation-20260912.md","Makefile","app/Operator/OperatorCalendarRecording.swift","app/Operator/OperatorCapturedSource.swift","app/Operator/OperatorControls.swift","app/Operator/OperatorDocument.swift","app/Operator/OperatorDocumentAssets.swift","app/Operator/OperatorDocumentExport.swift","app/Operator/OperatorDocumentStore.swift","app/Operator/OperatorLocalCapabilities.swift","app/Operator/OperatorMeetingCapture.swift","app/Operator/OperatorMeetingSession.swift","app/Operator/OperatorPromotionBodies.swift","app/Operator/OperatorPromotionExecutor.swift","app/Operator/OperatorPromotionGateway.swift","app/Operator/OperatorPromotionNativeHistory.swift","app/Operator/OperatorPromotionPlan.swift","app/Operator/OperatorPromotionPreview.swift","app/Operator/OperatorPromotionRecoveryStatus.swift","app/Operator/OperatorPromotionUndo.swift","app/Operator/OperatorPromotionUndoUI.swift","app/Operator/OperatorRecordingContext.swift","app/Operator/OperatorRecordingExcerpt.swift","app/Operator/OperatorRecordingPlayer.swift","app/Operator/OperatorRichAttachments.swift","app/Operator/OperatorRichEditor.swift","app/Operator/OperatorShell.swift","app/Operator/OperatorSourceActions.swift","app/Operator/OperatorSourceGateway.swift","app/Operator/OperatorSourceResolution.swift","app/Operator/OperatorSourceSelection.swift","app/Operator/OperatorSummaryInsertion.swift","app/Operator/OperatorTaskLinks.swift","app/Operator/OperatorTranscriptCorrection.swift","app/Operator/OperatorTranscriptCorrectionField.swift","app/Operator/OperatorTranscriptReview.swift","app/Operator/OperatorWorkViews.swift","app/Operator/OperatorWorkspace.swift","app/Operator/OperatorWorkspaceMigration.swift","app/Operator/OperatorWorkspaceViews.swift","app/Operator/OperatorWritingCapture.swift","app/Operator/OperatorWritingClipboard.swift","app/Operator/OperatorWritingDictation.swift","app/Operator/OperatorWritingGateway.swift","app/Operator/OperatorWritingPromotion.swift","app/Operator/OperatorWritingSource.swift","app/Operator/OperatorWritingSync.swift","app/Operator/test-legacy-writing-v1.sh","app/Operator/test-legacy-writing-v2.sh","app/Operator/test-summary-insertion-v1.sh","app/Operator/test-summary-insertion-v2.sh","app/Operator/test-summary-insertion-v3.sh","app/Operator/test-writing-dictation-v1.sh","app/Operator/test-writing-dictation-v2.sh","app/OperatorTests/OperatorCaptureTests.swift","app/OperatorTests/OperatorDocumentTests.swift","app/OperatorTests/OperatorLegacyWritingIntegrationTests.swift","app/OperatorTests/OperatorMeetingSessionTests.swift","app/OperatorTests/OperatorMeetingTranscriptionSessionTests.swift","app/OperatorTests/OperatorPromotionIntegrationTests.swift","app/OperatorTests/OperatorPromotionTests.swift","app/OperatorTests/OperatorSourceGatewayTests.swift","app/OperatorTests/OperatorSourceTests.swift","app/OperatorTests/OperatorSummaryInsertionTests.swift","app/OperatorTests/OperatorTranscriptCorrectionFieldTests.swift","app/OperatorTests/OperatorWorkspaceMigrationTests.swift","app/OperatorTests/OperatorWorkspaceTests.swift","app/OperatorTests/OperatorWritingDictationTests.swift","app/Support/InstallerLayout.swift","app/Support/InstallerLayoutTests.swift","app/Support/test-installer-layout-venues-v1.sh","app/Support/test-installer-layout-venues-v2.sh","app/ZEOPlayground/Meeting/LiveSpeechTranscriber.swift","app/ZEOPlayground/Meeting/LocalRecordingTranscriber.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudio.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudioFile.swift","app/ZEOPlayground/Meeting/MeetingArchivedTranscriber.swift","app/ZEOPlayground/Meeting/MeetingAudioArchive.swift","app/ZEOPlayground/Meeting/MeetingAudioPlayback.swift","app/ZEOPlayground/Meeting/MeetingCapture.swift","app/ZEOPlayground/Meeting/MeetingFinalization.swift","app/ZEOPlayground/Meeting/MeetingLiveTranscriptionRelay.swift","app/ZEOPlayground/Meeting/MeetingRecord.swift","app/ZEOPlayground/Meeting/MeetingStore.swift","app/ZEOPlayground/Meeting/MeetingSummary.swift","app/ZEOPlayground/Meeting/MeetingSummaryRuntime.swift","app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift","app/ZEOPlayground/Meeting/MeetingTranscriptWriter.swift","app/ZEOPlayground/Meeting/MeetingTranscriptionJob.swift","app/ZEOPlayground/Voice/VoiceCapture.swift","app/ZEOPlayground/test-live-speech-transcriber-v2.sh","app/ZEOPlayground/test-local-summary-v3.sh","app/ZEOPlayground/test-playground-v14.sh","app/ZEOPlayground/test-recording-transcriber-v3.sh","app/ZEOPlaygroundTests/LiveSpeechTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingArchivedAudioTests.swift","app/ZEOPlaygroundTests/MeetingArchivedTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingAudioArchiveTests.swift","app/ZEOPlaygroundTests/MeetingAudioPlaybackTests.swift","app/ZEOPlaygroundTests/MeetingFinalizationTests.swift","app/ZEOPlaygroundTests/MeetingImportTests.swift","app/ZEOPlaygroundTests/MeetingStartupTests.swift","app/ZEOPlaygroundTests/MeetingStoreTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptVersionTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptWriterTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptionJobTests.swift","app/ZEOPlaygroundTests/RecordingCompanionTests.swift","app/ZEOPlaygroundTests/VoiceCaptureLifecycleTests.swift","docs/migration/installer-layout-abi-review-20260912-v1.md","docs/migration/installer-layout-abi-review-20260912-v2.md","docs/migration/installer-layout-abi-review-20260912-v3.md","docs/migration/installer-layout-abi-review-20260912-v4.md","docs/migration/installer-layout-abi-review-20260912-v5.md","docs/migration/installer-layout-abi-review-20260912-v6.md","docs/migration/installer-layout-abi-review-20260912-v7.md","docs/migration/installer-layout-abi-review-20260912-v8.md","docs/migration/installer-layout-swift-sdk-20260912-v1.md","docs/migration/installer-layout-swift-sdk-20260912-v2.md","docs/migration/installer-layout-swift-sdk-20260912-v3.md","docs/migration/installer-layout-swift-sdk-20260912-v4.md","docs/migration/installer-layout-swift-sdk-20260912-v5.md","docs/migration/installer-layout-swift-sdk-20260912-v6.md","docs/migration/internal-operations-integration-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v2.md","docs/migration/internal-operations-integration-review-20260912-v3.md","docs/migration/internal-operations-renderer-prerequisite-20260912-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","docs/migration/operator-shell-expression-decomposition-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v2.md"],"version":"3.18.1","title":"Integrate Swift app workflows and qualify the native installer","message":"Integrate Swift app workflows and qualify the native installer","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":128,"number":7,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789480382,"updated":1789481423,"started":0,"finished":1789481423,"deploy_to":"","deploy_task":"","commit":"a0b4f9741587fde1db9a40d7bb13966406952a52","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/a0b4f9741587fde1db9a40d7bb13966406952a52","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":9},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/source_bundle.go","internal/localci/source_bundle_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/cleanup_diagnostic.go","internal/nativecontroller/cleanup_diagnostic_test.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/publish/publish.go","internal/publish/publish_test.go","internal/publish/source_bundle_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"","message":"Merge pull request #124 from rodriveracom/master/runtime-woodpecker-20260914\n\nQualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":114,"number":5,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789436913,"updated":1789483217,"started":0,"finished":1789483217,"deploy_to":"","deploy_task":"","commit":"fc7674464271bf336b9e6a3a6bd31b3dc7016f3d","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":12},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/source_bundle.go","internal/localci/source_bundle_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/cleanup_diagnostic.go","internal/nativecontroller/cleanup_diagnostic_test.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/publish/publish.go","internal/publish/publish_test.go","internal/publish/source_bundle_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":111,"number":4,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789435480,"updated":1789436914,"started":0,"finished":1789436914,"deploy_to":"","deploy_task":"","commit":"e1b65659e0e656f641736188e7cfa5c40ae4b8e5","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":5},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/source_bundle.go","internal/localci/source_bundle_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/publish/publish.go","internal/publish/publish_test.go","internal/publish/source_bundle_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":106,"number":3,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789432944,"updated":1789435481,"started":0,"finished":1789435481,"deploy_to":"","deploy_task":"","commit":"e47098c30d6ae7b3b9ba4b301203bcd2989f4fa5","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":4},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":101,"number":2,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789428583,"updated":1789432945,"started":0,"finished":1789432945,"deploy_to":"","deploy_task":"","commit":"f5bcc247afae03103eaf53c63976dc9177da13b3","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":3},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativecontroller/README.md","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":98,"number":1,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789426747,"updated":1789428585,"started":0,"finished":1789428585,"deploy_to":"","deploy_task":"","commit":"060cd80010031abec82396d89043c48fe32768f7","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":2},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""}]
```

## Evidence 17: readiness-1564130902/readiness-07.json

SHA256 `c6aa7cea6bc6eb6f77281df5276253b9eb6b8523ed3aa636cb60563cfc949117`

```text
0001: {
0002:   "agent_id": 4,
0003:   "evidence_directory": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1564130902",
0004:   "evidence_sha256": {
0005:     "agent4.json": "49e03aa9e538708186f6788c537c8a5f93493600dd11a556ad6c84d67e98c364",
0006:     "capacity.json": "10da7e158964dd59b6cf5419926f6d41f1d9a157dd7ee005618ec4eccb3ab8de",
0007:     "gate-logs.json": "5344b91b08bc75588675948206afb6a9f3b90e94f5a1cf7cabb332909f5c5e2f",
0008:     "gate-logs.txt": "6d3d4b2d1d58ee470b75b9eef3e233d728c4f8f90dad239f3f8a3f3c58b42c88",
0009:     "guest-runtime.txt": "3cbf27f9e2657e7eb03933bc32e0bb44fb87e12717e2b49ea4d960b082c0511e",
0010:     "launchd.txt": "b90fdb64be6d416ec18167ac631c6e8c4ab4d57de46a39c35026f17d6d4f9641",
0011:     "observation0.json": "09a6a59d72852bf349ac7682de81986a86c2941047f2f8bd48090ed9ed38a941",
0012:     "observation1.json": "5a9ff3998c2d8e001186b12c2ee262d117cdbc2e6f22364ef2782f50634e962b",
0013:     "owner.json": "7cccfe88ceea328b5b7a9064057be23dd174239dcdc72b27ad3084d327cb76f0",
0014:     "pipeline-list.json": "7813fd3d20f74eafb149cfc5e06a79ac6e6bde13809c0505d2ee5a8e30501e62",
0015:     "selected-pipeline.json": "12aa133725d46c1ca63733fbc0a67fd6e1e0681cc112d5e1838e5664e34c4533"
0016:   },
0017:   "gate_step_id": 481,
0018:   "observed_at": "2026-09-20T19:38:09.677873Z",
0019:   "pipeline_id": 383,
0020:   "pipeline_number": 47,
0021:   "pool": "zeo-org-20260920",
0022:   "real_pipeline_observed": true,
0023:   "repository_id": 2,
0024:   "worker_policy_id": "org-runtime-worker-20260920-v3",
0025:   "worker_state": "ENABLED",
0026:   "workflow_id": 118
0027: }
```

## Evidence 18: readiness-1564130902/selected-pipeline.json

SHA256 `12aa133725d46c1ca63733fbc0a67fd6e1e0681cc112d5e1838e5664e34c4533`

```text
0001: {"id":383,"number":47,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"running","errors":null,"created":1789913813,"updated":1789932877,"started":1789932877,"finished":0,"deploy_to":"","deploy_task":"","commit":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/6f26535b63460b25665f5b4ea17f1dcd72e05b35","reviewed_by":"","reviewed":0,"workflows":[{"id":118,"pipeline_id":383,"pid":1,"name":"runtime-go-v1","state":"running","started":1789932877,"agent_id":4,"children":[{"id":480,"uuid":"01M2ZJTN8KR3HS6N6N93T5NBQ4","pipeline_id":383,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1789932878,"finished":1789932882,"type":"clone"},{"id":481,"uuid":"01M2ZJTN8MMM2CSNX05EQFYVM3","pipeline_id":383,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1789932882,"type":"commands"}]}],"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/external_storage.go","internal/localci/worker_admission_host.go","internal/localci/worker_control_root_test.go","internal/localci/worker_live_preconditions_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #137 from rodriveracom/principal/org-pool-r9-20260920\n\nAdmit fresh worker venues with isolated pool and pinned control transport","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"}
```

## Evidence 19: readiness-2367832008/agent4.json

SHA256 `481a7f18c173d5cf4ceffc95ef860877ad0630f1295a1b76c79a608f7a853882`

```text
0001: {
0002:   "backend": "docker",
0003:   "capacity": 1,
0004:   "custom_labels": {
0005:     "!pool": "zeo-org-20260920",
0006:     "platform": "linux/arm64",
0007:     "repo": "*"
0008:   },
0009:   "id": 4,
0010:   "last_contact": 1789932965,
0011:   "no_schedule": false,
0012:   "platform": "linux/arm64",
0013:   "version": "3.18.1"
0014: }
```

## Evidence 20: readiness-2367832008/capacity.json

SHA256 `94cb95dc2b32db3316b814d46d4dad95426dbd57df8c7903d1db8939db10684b`

```text
0001: [
0002:   {
0003:     "floor": 41231686042,
0004:     "free": 198022352896,
0005:     "margin": 53711451750,
0006:     "path": "/Volumes/ZeoOrg20260920",
0007:     "reserve": 103079215104
0008:   },
0009:   {
0010:     "floor": 200040454554,
0011:     "free": 624071454720,
0012:     "margin": 252232308326,
0013:     "path": "/Volumes/AIPEMedia1",
0014:     "reserve": 171798691840
0015:   }
0016: ]
```

## Evidence 21: readiness-2367832008/gate-logs.json

SHA256 `0f321c26f4a5d0c045c40c633b9aba15c7609b5890175b548445ed91409196ec`

```text
0001: [{"id":130950,"step_id":481,"time":0,"line":0,"data":"KyB0ZXN0ICIkKGdpdCByZXYtcGFyc2UgSEVBRCkiID0gIiRDSV9DT01NSVRfU0hBIg==","type":0},{"id":130951,"step_id":481,"time":0,"line":1,"data":"KyB0ZXN0ICEgLWUgL3Zhci9ydW4vZG9ja2VyLnNvY2s=","type":0},{"id":130952,"step_id":481,"time":0,"line":2,"data":"KyB0ZXN0ICEgLWUgL1VzZXJz","type":0},{"id":130953,"step_id":481,"time":0,"line":3,"data":"KyB0ZXN0IC16ICIi","type":0},{"id":130954,"step_id":481,"time":0,"line":4,"data":"KyBjaG93biAtUiA2NTUzNDo2NTUzNCAu","type":0},{"id":130955,"step_id":481,"time":0,"line":5,"data":"KyBzdSAtcyAvYmluL2Jhc2ggbm9ib2R5IC1jICdzZXQgLWV1byBwaXBlZmFpbDsgdGVzdCAiJChpZCAtdSkiIC1uZSAwOyBleHBvcnQgSE9NRT0vb3B0L3plby1ob21lIEdPQ0FDSEU9L29wdC96ZW8taG9tZS9jYWNoZSBHT01PRENBQ0hFPS9vcHQvemVvLWhvbWUvbW9kOyBleHBvcnQgR09UT09MQ0hBSU49bG9jYWwgR09NQVhQUk9DUz0yIEdPRkxBR1M9LXA9MjsgaWYgdGVzdCAiJENJX0NPTU1JVF9SRUYiID0gcmVmcy9oZWFkcy9tYWluOyB0aGVu","type":0},{"id":130956,"step_id":481,"time":0,"line":6,"data":"ICBSRUxFQVNFX0JBU0U9JChnaXQgcmV2LXBhcnNlIEhFQUReMSk7","type":0},{"id":130957,"step_id":481,"time":0,"line":7,"data":"ZWxpZiB0ZXN0ICIkQ0lfUElQRUxJTkVfRVZFTlQiID0gbWFudWFsOyB0aGVu","type":0},{"id":130958,"step_id":481,"time":0,"line":8,"data":"ICBSRUxFQVNFX0JBU0U9JChnaXQgcmV2LXBhcnNlIC0tdmVyaWZ5ICIkWkVPX0dPVkVSTkFOQ0VfQkFTRV57Y29tbWl0fSIpOw==","type":0},{"id":130959,"step_id":481,"time":0,"line":9,"data":"ZWxzZQ==","type":0},{"id":130960,"step_id":481,"time":0,"line":10,"data":"ICBSRUxFQVNFX0JBU0U9JChnaXQgcmV2LXBhcnNlIHJlZnMvcmVtb3Rlcy9vcmlnaW4vbWFpbik7","type":0},{"id":130961,"step_id":481,"time":0,"line":11,"data":"Zmk7IGV4cG9ydCBSRUxFQVNFX0JBU0U7IHByaW50ZiAiWkVPX0dPVkVSTkFOQ0VfUkFOR0UgJXMgJXM=","type":0},{"id":130962,"step_id":481,"time":0,"line":12,"data":"IiAiJFJFTEVBU0VfQkFTRSIgIiRDSV9DT01NSVRfU0hBIjsgbWFrZSB2ZXJpZnk7IHByaW50ZiAibWFrZSB2ZXJpZnkgR1JFRU46IGV2ZXJ5IGNvbmZpZ3VyZWQgR28gY29ycHVzIGdhdGUgcGFzc2Vk","type":0},{"id":130963,"step_id":481,"time":0,"line":13,"data":"Iic=","type":0},{"id":130964,"step_id":481,"time":0,"line":14,"data":"WkVPX0dPVkVSTkFOQ0VfUkFOR0UgYWE1OWUwNDQwOTYzZTA5ZTY2Nzg0YmFmNTNkMjg1YzFmZTEzYjM2ZCA2ZjI2NTM1YjYzNDYwYjI1NjY1ZjViNGVhMTdmMWRjZDcyZTA1YjM1","type":0},{"id":130965,"step_id":481,"time":8,"line":15,"data":"cHJvamVjdCByZWdpc3RyeSB2YWxpZA==","type":0},{"id":130966,"step_id":481,"time":8,"line":16,"data":"ICB6ZW8tcnVudGltZTogQUNUSVZFICh2ZXJpZnktcnVudGltZSwgdmVyaWZ5LXByb2plY3RzKQ==","type":0},{"id":130967,"step_id":481,"time":8,"line":17,"data":"ICB6ZW8tYXBwOiBQTEFOTkVEICh2ZXJpZnktYXBwKQ==","type":0},{"id":130968,"step_id":481,"time":8,"line":18,"data":"G1szNG1SdW5uaW5nIEdvIFVuaXQgMSBnYXRlLi4uGyhCG1tt","type":0}]
```

## Evidence 22: readiness-2367832008/guest-runtime.txt

SHA256 `23f72aca3ff47568dcea7d8297e4075b1d3f7733f7f363f647dcabc016af67ee`

```text
0001: 0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831  /proc/2024/exe
0002: f31df14cac0f 195bad14b6a0 wp_01M2ZJTN8MMM2CSNX05EQFYVM3 Up About a minute
```

## Evidence 23: readiness-2367832008/launchd.txt

SHA256 `cd73ab359b235f09f9d7af80caaa179a1375d004c9cfccd6dd4c23405b5275ed`

```text
0001: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v3 = {
0002: 	active count = 1
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/worker.plist
0004: 	type = LaunchAgent
0005: 	state = running
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		worker
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
0015: 		--plan
0016: 		org-runtime-worker-20260920-v3
0017: 		--resting-exit
0018: 	}
0019: 
0020: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
0021: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
0022: 	inherited environment = {
0023: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0024: 	}
0025: 
0026: 	default environment = {
0027: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0028: 	}
0029: 
0030: 	environment = {
0031: 		OSLogRateLimit => 64
0032: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0033: 		LC_ALL => C
0034: 		HOME => /Users/rodbot
0035: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920.v3
0036: 	}
0037: 
0038: 	domain = gui/501 [100037]
0039: 	asid = 100037
0040: 	minimum runtime = 10
0041: 	exit timeout = 40
0042: 	runs = 1
0043: 	pid = 77514
0044: 	immediate reason = speculative
0045: 	forks = 128
0046: 	execs = 1
0047: 	initialized = 1
0048: 	trampolined = 1
0049: 	started suspended = 0
0050: 	proxy started suspended = 0
0051: 	checked allocations = 0 (queried = 1)
0052: 	checked allocations reason = no host
0053: 	checked allocations flags = 0x0
0054: 	last exit code = (never exited)
0055: 
0056: 	semaphores = {
0057: 		successful exit => 0
0058: 	}
0059: 
0060: 	resource coalition = {
0061: 		ID = 283964
0062: 		type = resource
0063: 		state = active
0064: 		active count = 1
0065: 		name = org.zeroemployee.zeo.ci.worker.org.20260920.v3
0066: 	}
0067: 
0068: 	jetsam coalition = {
0069: 		ID = 283965
0070: 		type = jetsam
0071: 		state = active
0072: 		active count = 1
0073: 		name = org.zeroemployee.zeo.ci.worker.org.20260920.v3
0074: 	}
0075: 
0076: 	spawn type = background (5)
0077: 	jetsam priority = 40
0078: 	jetsam memory limit (active) = (unlimited)
0079: 	jetsam memory limit (inactive) = (unlimited)
0080: 	jetsamproperties category = daemon
0081: 	jetsam thread limit = 32
0082: 	cpumon = default
0083: 
0084: 	properties = runatload | low priority i/o | inferred program
0085: }
```

## Evidence 24: readiness-2367832008/observation0.json

SHA256 `09a6a59d72852bf349ac7682de81986a86c2941047f2f8bd48090ed9ed38a941`

```text
0001: {"state":"PREPARING","at":"2026-09-20T19:34:26.966071Z"}
```

## Evidence 25: readiness-2367832008/observation1.json

SHA256 `5a9ff3998c2d8e001186b12c2ee262d117cdbc2e6f22364ef2782f50634e962b`

```text
0001: {"state":"ENABLED","at":"2026-09-20T19:34:36.564405Z"}
```

## Evidence 26: readiness-2367832008/owner.json

SHA256 `7cccfe88ceea328b5b7a9064057be23dd174239dcdc72b27ad3084d327cb76f0`

```text
0001: {"schema":"zeo.worker-admission-owner/v1","root":"/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920","policy_digest":"5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4"}
```

## Evidence 27: readiness-2367832008/pipeline-list.json

SHA256 `7813fd3d20f74eafb149cfc5e06a79ac6e6bde13809c0505d2ee5a8e30501e62`

```text
0001: [{"id":383,"number":47,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"running","errors":null,"created":1789913813,"updated":1789932877,"started":1789932877,"finished":0,"deploy_to":"","deploy_task":"","commit":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/6f26535b63460b25665f5b4ea17f1dcd72e05b35","reviewed_by":"","reviewed":0,"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/external_storage.go","internal/localci/worker_admission_host.go","internal/localci/worker_control_root_test.go","internal/localci/worker_live_preconditions_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #137 from rodriveracom/principal/org-pool-r9-20260920\n\nAdmit fresh worker venues with isolated pool and pinned control transport","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":370,"number":45,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"killed","errors":null,"created":1789908846,"updated":1789922446,"started":1789922046,"finished":1789922446,"deploy_to":"","deploy_task":"","commit":"3ce22ae73ad5207f599b7a7284351188c9877416","branch":"main","rerun_count":0,"ref":"refs/pull/137/merge","refspec":"principal/org-pool-r9-20260920:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/137","reviewed_by":"","reviewed":0,"cancel_info":{"canceled_by_user":"profrod-principal"},"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/external_storage.go","internal/localci/worker_admission_host.go","internal/localci/worker_control_root_test.go","internal/localci/worker_live_preconditions_test.go"],"pr_draft":true,"version":"3.18.1","title":"Route runtime CI to the dedicated org pool and verify admission preconditions","message":"Route runtime CI to the dedicated org pool and verify admission preconditions","timestamp":0,"sender":"matorclawson","author_email":""},{"id":354,"number":43,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789872556,"updated":1789908848,"started":0,"finished":1789908848,"deploy_to":"","deploy_task":"","commit":"da801d1116b5d978dd66c15383ceda0bf6362443","branch":"main","rerun_count":0,"ref":"refs/pull/137/merge","refspec":"principal/org-pool-r9-20260920:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/137","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":45},"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/worker_live_preconditions_test.go"],"pr_draft":true,"version":"3.18.1","title":"Route runtime CI to the dedicated org pool and verify admission preconditions","message":"Route runtime CI to the dedicated org pool and verify admission preconditions","timestamp":0,"sender":"matorclawson","author_email":""},{"id":343,"number":42,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789868330,"updated":1789868331,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"d5b9285caadd490269af2c8bd6b7fbbbfee8d72b","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"changed_files":[".release/ducktyper-ci-terminal-evidence.md",".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/model.go","internal/localci/recovery.go","internal/localci/runner.go","internal/localci/server_evidence_bound_test.go","internal/localci/server_observer.go","internal/localci/server_policy.go","internal/localci/source_bound_test.go","internal/localci/store.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_migration_guest.go","internal/localci/worker_migration_host_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"Support bounded DuckTyper worker and trusted CI evidence","message":"Support bounded DuckTyper worker and trusted CI evidence","timestamp":0,"sender":"matorclawson","author_email":""},{"id":337,"number":40,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789867188,"updated":1789913815,"started":0,"finished":1789913815,"deploy_to":"","deploy_task":"","commit":"aa59e0440963e09e66784baf53d285c1fe13b36d","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/aa59e0440963e09e66784baf53d285c1fe13b36d","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":47},"changed_files":[".release/worker-label-migration.md",".release/worker-transition-migration-guard.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-migration-20260920/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_migration.go","internal/localci/worker_migration_guest.go","internal/localci/worker_migration_guest_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_preflight_test.go","internal/localci/worker_transition_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #136 from rodriveracom/principal/worker-v2-migration-20260920\n\nMigrate pinned worker labels with paused registration and recovery","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":335,"number":39,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789866559,"updated":1789866560,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"f8569db91b5a4549426119846e43c754b4f79751","branch":"main","rerun_count":0,"ref":"refs/pull/136/merge","refspec":"principal/worker-v2-migration-20260920:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/136","reviewed_by":"","reviewed":0,"changed_files":[".release/worker-label-migration.md",".release/worker-transition-migration-guard.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-migration-20260920/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_migration.go","internal/localci/worker_migration_guest.go","internal/localci/worker_migration_guest_test.go","internal/localci/worker_migration_host_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_preflight_test.go","internal/localci/worker_transition_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"Migrate pinned worker labels with paused registration and recovery","message":"Migrate pinned worker labels with paused registration and recovery","timestamp":0,"sender":"matorclawson","author_email":""},{"id":325,"number":38,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789860032,"updated":1789867189,"started":0,"finished":1789867189,"deploy_to":"","deploy_task":"","commit":"71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/71f15edf5d4bff7bf37e71aac8bba7a7efa303d2","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":40},"changed_files":[".release/worker-v2-admission.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-20260919/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #135 from rodriveracom/principal/worker-v2-review-20260919\n\nAdd bounded worker v2 admission and guard transition ownership","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":323,"number":37,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789858337,"updated":1789858338,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"67d049f93aeea0e6f1f74d29abe33e485e178747","branch":"main","rerun_count":0,"ref":"refs/pull/135/merge","refspec":"principal/worker-v2-review-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/135","reviewed_by":"","reviewed":0,"changed_files":[".release/worker-v2-admission.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-20260919/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"Add bounded worker v2 admission and guard transition ownership","message":"Add bounded worker v2 admission and guard transition ownership","timestamp":0,"sender":"rodriveracom","author_email":""},{"id":320,"number":35,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789857989,"updated":1789860034,"started":0,"finished":1789860034,"deploy_to":"","deploy_task":"","commit":"3fde6b61d73b03b54840eadab07d7a5a37452e41","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/3fde6b61d73b03b54840eadab07d7a5a37452e41","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":38},"changed_files":[".release/architect-acquisition-custody-continuation.md",".release/architect-binding-expiry-escalation.md",".release/architect-bootstrap-observation-expiry.md",".release/architect-canonical-facts.md",".release/architect-conversation-reconciliation.md",".release/architect-draft-utf8.md",".release/architect-exceptional-custodian-recovery.md",".release/architect-exceptional-executor.md",".release/architect-input-and-custody.md",".release/architect-missing-response.md",".release/architect-native-acquisition.md",".release/architect-native-bootstrap-proof.md",".release/architect-native-custody-export.md",".release/architect-native-partition-initialization.md",".release/architect-native-window-renewal.md",".release/architect-native-window.md",".release/architect-operator-observation.md",".release/architect-policy-admission.md",".release/architect-process-custody-lock.md",".release/architect-provider-callback-custody.md",".release/architect-recovery-observation.md",".release/architect-retirement-isolation.md",".release/architect-staged-native-recovery.md",".release/architect-stop-incarnation-fence.md",".release/architect-text-observation.md",".release/integrated-recovery-checkpoints.md",".release/isolated-provider-restoration.md",".release/native-provider-continuity.md",".release/provider-observation-isolation.md",".release/restricted-tool-execution.md",".release/standing-recovery-broker.md",".release/supervisor-custody-shutdown.md","cmd/zeo-bootstrap/main.go","cmd/zeo-bootstrap/native_acquire.go","cmd/zeo-bootstrap/native_acquire_observe_test.go","cmd/zeo-bootstrap/native_acquire_test.go","cmd/zeo-bootstrap/native_window.go","cmd/zeo-bootstrap/native_window_test.go","cmd/zeo/architect.go","cmd/zeo/architect_interaction.go","cmd/zeo/architect_interaction_test.go","cmd/zeo/architect_recovery.go","cmd/zeo/architect_recovery_test.go","cmd/zeo/architect_target.go","cmd/zeo/architect_test.go","cmd/zeo/architect_text.go","cmd/zeo/architect_text_test.go","cmd/zeo/ci_native.go","cmd/zeo/ci_native_bootstrap.go","cmd/zeo/main.go","cmd/zeo/principal.go","contracts/contracts_test.go","contracts/organization_attempt.schema.json","contracts/organization_topology_v2.schema.json","docs/acceptance/architect-bootstrap-operational-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/repository-gate.recipe.sh","docs/acceptance/architect-installer-reconciliation-20260918/continue-install.sh","docs/acceptance/architect-integrated-recovery-20260917/5247aeb-remaining-gates.recipe.sh","docs/acceptance/architect-integrated-recovery-20260917/c69ef28-repository-gate.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/5ea50af-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/9a8a8d6-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/administrator-preflight.sh","docs/acceptance/architect-native-integration-20260918/df86b59-darwin-cross-build.recipe.sh","docs/acceptance/architect-native-integration-20260918/df86b59-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/install-acquisition-tools.sh","docs/acceptance/architect-native-window-20260918/administrator-prepare.sh","docs/acceptance/architect-native-window-20260918/continue-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-attached.sh","docs/acceptance/architect-native-window-20260918/continue-guest-console.sh","docs/acceptance/architect-native-window-20260918/continue-guest-key-owners.sh","docs/acceptance/architect-native-window-20260918/continue-guest-quota.sh","docs/acceptance/architect-native-window-20260918/continue-preflight.sh","docs/acceptance/architect-native-window-20260918/continue-provisioned-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-zero.sh","docs/acceptance/architect-native-window-20260918/initialize-partition.sh","docs/acceptance/architect-native-window-20260918/inspect-acquisition-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-agent-window.sh","docs/acceptance/architect-native-window-20260918/inspect-attempt.sh","docs/acceptance/architect-native-window-20260918/inspect-container-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-guest-ssh-key.sh","docs/acceptance/architect-native-window-20260918/inspect-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-diagnostic.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-window.sh","docs/acceptance/architect-native-window-20260918/prepare-guest-console.sh","docs/acceptance/architect-native-window-20260918/prepare-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/renew-disjoint-acquisition.sh","docs/acceptance/architect-native-window-20260918/renew-window.sh","docs/acceptance/architect-native-window-20260918/test-memory-preflight.sh","docs/acceptance/architect-overnight-integration-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-overnight-integration-20260917/install-guest.sh","docs/acceptance/architect-overnight-integration-20260917/install-host.sh","docs/acceptance/architect-overnight-integration-20260917/repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-0a1ba27-repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-darwin-cross-build.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-repository-gate.recipe.sh","docs/architect-execution-boundary.md","docs/architect-integrated-recovery-20260917.md","docs/architect-integrated-recovery-plan-20260917.md","docs/architect-operator-reliability-20260916.md","docs/architect-publication-review-20260919.md","docs/architect-standing-recovery-policy-20260917.md","docs/architect-supervisor-shutdown-20260917.md","docs/models/standing-recovery-protocol.md","internal/bootstraptools/native_acquire.go","internal/bootstraptools/native_acquire_local.go","internal/bootstraptools/native_acquire_local_test.go","internal/bootstraptools/native_acquire_observe.go","internal/bootstraptools/native_acquire_observe_test.go","internal/bootstraptools/native_acquire_supervision.go","internal/bootstraptools/native_acquire_supervision_test.go","internal/bootstraptools/native_acquire_test.go","internal/bootstraptools/native_window_acquisition_effectful.go","internal/bootstraptools/native_window_acquisition_effectful_test.go","internal/bootstraptools/native_window_acquisition_guard_resume.go","internal/bootstraptools/native_window_acquisition_guard_resume_test.go","internal/bootstraptools/native_window_acquisition_resume.go","internal/bootstraptools/native_window_acquisition_resume_test.go","internal/bootstraptools/native_window_agent.go","internal/bootstraptools/native_window_agent_policy.go","internal/bootstraptools/native_window_agent_policy_test.go","internal/bootstraptools/native_window_agent_test.go","internal/bootstraptools/native_window_allocate.go","internal/bootstraptools/native_window_allocate_test.go","internal/bootstraptools/native_window_attached_resume.go","internal/bootstraptools/native_window_backing.go","internal/bootstraptools/native_window_backing_test.go","internal/bootstraptools/native_window_guest.go","internal/bootstraptools/native_window_guest_continue.go","internal/bootstraptools/native_window_guest_continue_test.go","internal/bootstraptools/native_window_guest_key.go","internal/bootstraptools/native_window_guest_key_test.go","internal/bootstraptools/native_window_guest_test.go","internal/bootstraptools/native_window_monitor.go","internal/bootstraptools/native_window_monitor_test.go","internal/bootstraptools/native_window_observe.go","internal/bootstraptools/native_window_partition_guard.go","internal/bootstraptools/native_window_partition_guard_test.go","internal/bootstraptools/native_window_partition_resume.go","internal/bootstraptools/native_window_partition_resume_test.go","internal/bootstraptools/native_window_prepare.go","internal/bootstraptools/native_window_process.go","internal/bootstraptools/native_window_process_test.go","internal/bootstraptools/native_window_reconcile.go","internal/bootstraptools/native_window_reconcile_attached.go","internal/bootstraptools/native_window_reconcile_attached_test.go","internal/bootstraptools/native_window_reconcile_test.go","internal/bootstraptools/native_window_renew.go","internal/bootstraptools/native_window_renew_test.go","internal/bootstraptools/native_window_resume.go","internal/bootstraptools/native_window_resume_test.go","internal/bootstraptools/native_window_ssh.go","internal/bootstraptools/native_window_ssh_reconcile.go","internal/bootstraptools/native_window_ssh_reconcile_test.go","internal/bootstraptools/native_window_ssh_test.go","internal/bootstraptools/native_window_whole.go","internal/bootstraptools/native_window_whole_test.go","internal/bootstraptools/native_window_zero_resume.go","internal/bootstraptools/native_window_zero_resume_test.go","internal/bootstraptools/testdata/native-image-disk9.json","internal/bootstraptools/testdata/native-unpartitioned-disk9.json","internal/bootstraptools/testdata/native-whole-disk9.json","internal/boundedtool/arch_linux_amd64.go","internal/boundedtool/arch_linux_arm64.go","internal/boundedtool/containment_linux.go","internal/boundedtool/containment_other.go","internal/boundedtool/lifecycle_linux_test.go","internal/boundedtool/read.go","internal/boundedtool/runner_linux.go","internal/boundedtool/runner_linux_test.go","internal/boundedtool/types.go","internal/custodianrecovery/admission.go","internal/custodianrecovery/canonical.go","internal/custodianrecovery/offline_approval.go","internal/custodianrecovery/offline_approval_test.go","internal/custodianrecovery/process_continuity_test.go","internal/custodianrecovery/production.go","internal/custodianrecovery/production_combined_test.go","internal/custodianrecovery/production_test.go","internal/custodianrecovery/recovery.go","internal/custodianrecovery/recovery_test.go","internal/lifecycle/allocation_custody_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_test.go","internal/lifecycle/continuity_results.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/incarnation.go","internal/lifecycle/native_continuity_test.go","internal/lifecycle/native_descendant_boundary_test.go","internal/lifecycle/native_stop_boundary_test.go","internal/lifecycle/operator_observation.go","internal/lifecycle/operator_observation_test.go","internal/lifecycle/organization_binding.go","internal/lifecycle/provider_custody.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_shutdown.go","internal/lifecycle/provider_stop_fence_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/restoration_continuity_test.go","internal/lifecycle/rotation.go","internal/lifecycle/rotation_isolation_test.go","internal/lifecycle/store.go","internal/lifecycle/supervision.go","internal/lifecycle/types.go","internal/meetings/inspect_reviews.go","internal/meetings/inspect_reviews_test.go","internal/nativeci/bootstrap_proof.go","internal/nativeci/bootstrap_proof_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/protocol.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/operator/inspect.go","internal/operator/inspect_test.go","internal/operator/operations.go","internal/operator/protocol_test.go","internal/operator/recovery.go","internal/operator/recovery_test.go","internal/operator/store.go","internal/operatorinteraction/reconcile.go","internal/operatorinteraction/reconcile_test.go","internal/operatorinteraction/store.go","internal/operatorinteraction/store_test.go","internal/organization/binding_guard.go","internal/organization/checkpoint_fence.go","internal/organization/inspect_work.go","internal/organization/inspect_work_test.go","internal/organization/organization.go","internal/organization/topology.go","internal/organization/topology_test.go","internal/organization/work.go","internal/outcomes/inspect.go","internal/outcomes/inspect_test.go","internal/outcomes/store.go","internal/relay/exceptional_reconcile.go","internal/service/api.go","internal/service/architect.go","internal/service/architect_authority.go","internal/service/architect_recovery_visibility.go","internal/service/architect_recovery_visibility_test.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/capacity.go","internal/service/coordinator.go","internal/service/endpoint_restore_ownership_test.go","internal/service/expired_binding_continuity_test.go","internal/service/native_recovery_adapter.go","internal/service/native_recovery_adapter_test.go","internal/service/operator.go","internal/service/provider_callback_shutdown_test.go","internal/service/recovery_admission.go","internal/service/recovery_admission_test.go","internal/service/recovery_configuration.go","internal/service/reliability_boundaries_test.go","internal/service/restoration_isolation_test.go","internal/service/restoration_obligations_test.go","internal/service/runtime_callbacks.go","internal/service/runtime_tasks.go","internal/service/shutdown.go","internal/service/standing_recovery.go","internal/service/standing_recovery_test.go","internal/service/startup_budget.go","internal/service/supervisor_isolation.go","internal/standingrecovery/canonical.go","internal/standingrecovery/canonical_test.go","internal/standingrecovery/detection.go","internal/standingrecovery/maintenance.go","internal/standingrecovery/native_attempt.go","internal/standingrecovery/native_attempt_test.go","internal/standingrecovery/operator_admission.go","internal/standingrecovery/protocol_model_test.go","internal/standingrecovery/recovery.go","internal/standingrecovery/recovery_test.go","internal/standingrecovery/supervisor.go","protocol/operator-v1.schema.json"],"version":"3.18.1","title":"","message":"Merge pull request #133 from rodriveracom/principal/architect-operator-reliability-20260919\n\nArchitect interaction and fenced recovery of commissioned work","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":309,"number":34,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789849603,"updated":1789858339,"started":0,"finished":1789858339,"deploy_to":"","deploy_task":"","commit":"8f0e4beb656bc38fdb62172b2d9bcb25137917d2","branch":"main","rerun_count":0,"ref":"refs/pull/135/merge","refspec":"principal/worker-v2-review-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/135","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":37},"changed_files":[".release/worker-v2-admission.md","cmd/zeo/ci_worker.go","docs/acceptance/worker-v2-20260919/review.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"Add bounded worker v2 admission and guard transition ownership","message":"Add bounded worker v2 admission and guard transition ownership","timestamp":0,"sender":"matorclawson","author_email":""},{"id":305,"number":33,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789848253,"updated":1789848254,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"c76c985e483d308640ab33f8b1dc93968e2aded0","branch":"main","rerun_count":0,"ref":"refs/pull/133/merge","refspec":"principal/architect-operator-reliability-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/133","reviewed_by":"","reviewed":0,"changed_files":[".release/architect-acquisition-custody-continuation.md",".release/architect-binding-expiry-escalation.md",".release/architect-bootstrap-observation-expiry.md",".release/architect-canonical-facts.md",".release/architect-conversation-reconciliation.md",".release/architect-draft-utf8.md",".release/architect-exceptional-custodian-recovery.md",".release/architect-exceptional-executor.md",".release/architect-input-and-custody.md",".release/architect-missing-response.md",".release/architect-native-acquisition.md",".release/architect-native-bootstrap-proof.md",".release/architect-native-custody-export.md",".release/architect-native-partition-initialization.md",".release/architect-native-window-renewal.md",".release/architect-native-window.md",".release/architect-operator-observation.md",".release/architect-policy-admission.md",".release/architect-process-custody-lock.md",".release/architect-provider-callback-custody.md",".release/architect-recovery-observation.md",".release/architect-retirement-isolation.md",".release/architect-staged-native-recovery.md",".release/architect-stop-incarnation-fence.md",".release/architect-text-observation.md",".release/integrated-recovery-checkpoints.md",".release/isolated-provider-restoration.md",".release/native-provider-continuity.md",".release/provider-observation-isolation.md",".release/restricted-tool-execution.md",".release/standing-recovery-broker.md",".release/supervisor-custody-shutdown.md","cmd/zeo-bootstrap/main.go","cmd/zeo-bootstrap/native_acquire.go","cmd/zeo-bootstrap/native_acquire_observe_test.go","cmd/zeo-bootstrap/native_acquire_test.go","cmd/zeo-bootstrap/native_window.go","cmd/zeo-bootstrap/native_window_test.go","cmd/zeo/architect.go","cmd/zeo/architect_interaction.go","cmd/zeo/architect_interaction_test.go","cmd/zeo/architect_recovery.go","cmd/zeo/architect_recovery_test.go","cmd/zeo/architect_target.go","cmd/zeo/architect_test.go","cmd/zeo/architect_text.go","cmd/zeo/architect_text_test.go","cmd/zeo/ci_native.go","cmd/zeo/ci_native_bootstrap.go","cmd/zeo/main.go","cmd/zeo/principal.go","contracts/contracts_test.go","contracts/organization_attempt.schema.json","contracts/organization_topology_v2.schema.json","docs/acceptance/architect-bootstrap-operational-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/repository-gate.recipe.sh","docs/acceptance/architect-installer-reconciliation-20260918/continue-install.sh","docs/acceptance/architect-integrated-recovery-20260917/5247aeb-remaining-gates.recipe.sh","docs/acceptance/architect-integrated-recovery-20260917/c69ef28-repository-gate.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/5ea50af-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/9a8a8d6-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/administrator-preflight.sh","docs/acceptance/architect-native-integration-20260918/df86b59-darwin-cross-build.recipe.sh","docs/acceptance/architect-native-integration-20260918/df86b59-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/install-acquisition-tools.sh","docs/acceptance/architect-native-window-20260918/administrator-prepare.sh","docs/acceptance/architect-native-window-20260918/continue-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-attached.sh","docs/acceptance/architect-native-window-20260918/continue-guest-console.sh","docs/acceptance/architect-native-window-20260918/continue-guest-key-owners.sh","docs/acceptance/architect-native-window-20260918/continue-guest-quota.sh","docs/acceptance/architect-native-window-20260918/continue-preflight.sh","docs/acceptance/architect-native-window-20260918/continue-provisioned-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-zero.sh","docs/acceptance/architect-native-window-20260918/initialize-partition.sh","docs/acceptance/architect-native-window-20260918/inspect-acquisition-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-agent-window.sh","docs/acceptance/architect-native-window-20260918/inspect-attempt.sh","docs/acceptance/architect-native-window-20260918/inspect-container-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-guest-ssh-key.sh","docs/acceptance/architect-native-window-20260918/inspect-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-diagnostic.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-window.sh","docs/acceptance/architect-native-window-20260918/prepare-guest-console.sh","docs/acceptance/architect-native-window-20260918/prepare-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/renew-disjoint-acquisition.sh","docs/acceptance/architect-native-window-20260918/renew-window.sh","docs/acceptance/architect-native-window-20260918/test-memory-preflight.sh","docs/acceptance/architect-overnight-integration-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-overnight-integration-20260917/install-guest.sh","docs/acceptance/architect-overnight-integration-20260917/install-host.sh","docs/acceptance/architect-overnight-integration-20260917/repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-0a1ba27-repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-darwin-cross-build.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-repository-gate.recipe.sh","docs/architect-execution-boundary.md","docs/architect-integrated-recovery-20260917.md","docs/architect-integrated-recovery-plan-20260917.md","docs/architect-operator-reliability-20260916.md","docs/architect-publication-review-20260919.md","docs/architect-standing-recovery-policy-20260917.md","docs/architect-supervisor-shutdown-20260917.md","docs/models/standing-recovery-protocol.md","internal/bootstraptools/native_acquire.go","internal/bootstraptools/native_acquire_local.go","internal/bootstraptools/native_acquire_local_test.go","internal/bootstraptools/native_acquire_observe.go","internal/bootstraptools/native_acquire_observe_test.go","internal/bootstraptools/native_acquire_supervision.go","internal/bootstraptools/native_acquire_supervision_test.go","internal/bootstraptools/native_acquire_test.go","internal/bootstraptools/native_window_acquisition_effectful.go","internal/bootstraptools/native_window_acquisition_effectful_test.go","internal/bootstraptools/native_window_acquisition_guard_resume.go","internal/bootstraptools/native_window_acquisition_guard_resume_test.go","internal/bootstraptools/native_window_acquisition_resume.go","internal/bootstraptools/native_window_acquisition_resume_test.go","internal/bootstraptools/native_window_agent.go","internal/bootstraptools/native_window_agent_policy.go","internal/bootstraptools/native_window_agent_policy_test.go","internal/bootstraptools/native_window_agent_test.go","internal/bootstraptools/native_window_allocate.go","internal/bootstraptools/native_window_allocate_test.go","internal/bootstraptools/native_window_attached_resume.go","internal/bootstraptools/native_window_backing.go","internal/bootstraptools/native_window_backing_test.go","internal/bootstraptools/native_window_guest.go","internal/bootstraptools/native_window_guest_continue.go","internal/bootstraptools/native_window_guest_continue_test.go","internal/bootstraptools/native_window_guest_key.go","internal/bootstraptools/native_window_guest_key_test.go","internal/bootstraptools/native_window_guest_test.go","internal/bootstraptools/native_window_monitor.go","internal/bootstraptools/native_window_monitor_test.go","internal/bootstraptools/native_window_observe.go","internal/bootstraptools/native_window_partition_guard.go","internal/bootstraptools/native_window_partition_guard_test.go","internal/bootstraptools/native_window_partition_resume.go","internal/bootstraptools/native_window_partition_resume_test.go","internal/bootstraptools/native_window_prepare.go","internal/bootstraptools/native_window_process.go","internal/bootstraptools/native_window_process_test.go","internal/bootstraptools/native_window_reconcile.go","internal/bootstraptools/native_window_reconcile_attached.go","internal/bootstraptools/native_window_reconcile_attached_test.go","internal/bootstraptools/native_window_reconcile_test.go","internal/bootstraptools/native_window_renew.go","internal/bootstraptools/native_window_renew_test.go","internal/bootstraptools/native_window_resume.go","internal/bootstraptools/native_window_resume_test.go","internal/bootstraptools/native_window_ssh.go","internal/bootstraptools/native_window_ssh_reconcile.go","internal/bootstraptools/native_window_ssh_reconcile_test.go","internal/bootstraptools/native_window_ssh_test.go","internal/bootstraptools/native_window_whole.go","internal/bootstraptools/native_window_whole_test.go","internal/bootstraptools/native_window_zero_resume.go","internal/bootstraptools/native_window_zero_resume_test.go","internal/bootstraptools/testdata/native-image-disk9.json","internal/bootstraptools/testdata/native-unpartitioned-disk9.json","internal/bootstraptools/testdata/native-whole-disk9.json","internal/boundedtool/arch_linux_amd64.go","internal/boundedtool/arch_linux_arm64.go","internal/boundedtool/containment_linux.go","internal/boundedtool/containment_other.go","internal/boundedtool/lifecycle_linux_test.go","internal/boundedtool/read.go","internal/boundedtool/runner_linux.go","internal/boundedtool/runner_linux_test.go","internal/boundedtool/types.go","internal/custodianrecovery/admission.go","internal/custodianrecovery/canonical.go","internal/custodianrecovery/offline_approval.go","internal/custodianrecovery/offline_approval_test.go","internal/custodianrecovery/process_continuity_test.go","internal/custodianrecovery/production.go","internal/custodianrecovery/production_combined_test.go","internal/custodianrecovery/production_test.go","internal/custodianrecovery/recovery.go","internal/custodianrecovery/recovery_test.go","internal/lifecycle/allocation_custody_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_test.go","internal/lifecycle/continuity_results.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/incarnation.go","internal/lifecycle/native_continuity_test.go","internal/lifecycle/native_descendant_boundary_test.go","internal/lifecycle/native_stop_boundary_test.go","internal/lifecycle/operator_observation.go","internal/lifecycle/operator_observation_test.go","internal/lifecycle/organization_binding.go","internal/lifecycle/provider_custody.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_shutdown.go","internal/lifecycle/provider_stop_fence_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/restoration_continuity_test.go","internal/lifecycle/rotation.go","internal/lifecycle/rotation_isolation_test.go","internal/lifecycle/store.go","internal/lifecycle/supervision.go","internal/lifecycle/types.go","internal/meetings/inspect_reviews.go","internal/meetings/inspect_reviews_test.go","internal/nativeci/bootstrap_proof.go","internal/nativeci/bootstrap_proof_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/protocol.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/operator/inspect.go","internal/operator/inspect_test.go","internal/operator/operations.go","internal/operator/protocol_test.go","internal/operator/recovery.go","internal/operator/recovery_test.go","internal/operator/store.go","internal/operatorinteraction/reconcile.go","internal/operatorinteraction/reconcile_test.go","internal/operatorinteraction/store.go","internal/operatorinteraction/store_test.go","internal/organization/binding_guard.go","internal/organization/checkpoint_fence.go","internal/organization/inspect_work.go","internal/organization/inspect_work_test.go","internal/organization/organization.go","internal/organization/topology.go","internal/organization/topology_test.go","internal/organization/work.go","internal/outcomes/inspect.go","internal/outcomes/inspect_test.go","internal/outcomes/store.go","internal/relay/exceptional_reconcile.go","internal/service/api.go","internal/service/architect.go","internal/service/architect_authority.go","internal/service/architect_recovery_visibility.go","internal/service/architect_recovery_visibility_test.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/capacity.go","internal/service/coordinator.go","internal/service/endpoint_restore_ownership_test.go","internal/service/expired_binding_continuity_test.go","internal/service/native_recovery_adapter.go","internal/service/native_recovery_adapter_test.go","internal/service/operator.go","internal/service/provider_callback_shutdown_test.go","internal/service/recovery_admission.go","internal/service/recovery_admission_test.go","internal/service/recovery_configuration.go","internal/service/reliability_boundaries_test.go","internal/service/restoration_isolation_test.go","internal/service/restoration_obligations_test.go","internal/service/runtime_callbacks.go","internal/service/runtime_tasks.go","internal/service/shutdown.go","internal/service/standing_recovery.go","internal/service/standing_recovery_test.go","internal/service/startup_budget.go","internal/service/supervisor_isolation.go","internal/standingrecovery/canonical.go","internal/standingrecovery/canonical_test.go","internal/standingrecovery/detection.go","internal/standingrecovery/maintenance.go","internal/standingrecovery/native_attempt.go","internal/standingrecovery/native_attempt_test.go","internal/standingrecovery/operator_admission.go","internal/standingrecovery/protocol_model_test.go","internal/standingrecovery/recovery.go","internal/standingrecovery/recovery_test.go","internal/standingrecovery/supervisor.go","protocol/operator-v1.schema.json"],"pr_draft":true,"version":"3.18.1","title":"Architect interaction and fenced recovery of commissioned work","message":"Architect interaction and fenced recovery of commissioned work","timestamp":0,"sender":"matorclawson","author_email":""},{"id":298,"number":31,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789837914,"updated":1789857990,"started":0,"finished":1789857990,"deploy_to":"","deploy_task":"","commit":"b696be62a61561ee78a5d6e13ffbc6478fc7a31d","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/b696be62a61561ee78a5d6e13ffbc6478fc7a31d","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":35},"changed_files":[".github/workflows/ci-policy-release-v1.yml",".github/workflows/ci.yml",".github/workflows/inference-native-engine-v1.yml",".github/workflows/inference-native-engine-v2.yml",".github/workflows/operator-native.yml",".github/workflows/publish.yml",".github/workflows/runtime-native.yml",".github/workflows/runtime-release-publish-v1.yml",".github/workflows/zeo.yml",".release/ci-woodpecker-gate-v1.md",".woodpecker/runtime-go-v1.yml","CONTRIBUTING.md","README.md","docs/ci-gate.md","docs/ci-migration.md","docs/ci-usage.md","docs/migration/go-only-ci-policy-caller-design-20260912-v3.md","docs/migration/go-only-ci-policy-generation-design-20260912-v1.md","docs/migration/go-only-ci-policy-necessity-audit-20260911-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","internal/cipolicyrelease/migration_test.go","internal/cipolicyrelease/producer_test.go","scripts/ci-ruleset-migrate.sh"],"version":"3.18.1","title":"","message":"Merge pull request #134 from rodriveracom/principal/woodpecker-gate-v1\n\nRetire automatic Actions and retain the App owned Woodpecker gate","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":296,"number":30,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789837689,"updated":1789837690,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"5929a466139177408d1718cd0175ff8320290699","branch":"main","rerun_count":0,"ref":"refs/pull/134/merge","refspec":"principal/woodpecker-gate-v1:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/134","reviewed_by":"","reviewed":0,"changed_files":[".github/workflows/ci-policy-release-v1.yml",".github/workflows/ci.yml",".github/workflows/inference-native-engine-v1.yml",".github/workflows/inference-native-engine-v2.yml",".github/workflows/operator-native.yml",".github/workflows/publish.yml",".github/workflows/runtime-native.yml",".github/workflows/runtime-release-publish-v1.yml",".github/workflows/zeo.yml",".release/ci-woodpecker-gate-v1.md",".woodpecker/runtime-go-v1.yml","CONTRIBUTING.md","README.md","docs/ci-gate.md","docs/ci-migration.md","docs/ci-usage.md","docs/migration/go-only-ci-policy-caller-design-20260912-v3.md","docs/migration/go-only-ci-policy-generation-design-20260912-v1.md","docs/migration/go-only-ci-policy-necessity-audit-20260911-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","internal/cipolicyrelease/migration_test.go","internal/cipolicyrelease/producer_test.go","scripts/ci-ruleset-migrate.sh"],"version":"3.18.1","title":"Retire automatic Actions and retain the App owned Woodpecker gate","message":"Retire automatic Actions and retain the App owned Woodpecker gate","timestamp":0,"sender":"matorclawson","author_email":""},{"id":256,"number":29,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789783125,"updated":1789868332,"started":0,"finished":1789868332,"deploy_to":"","deploy_task":"","commit":"f7d3a476dd5cd22cb7e46acdafed75464b1f0b4b","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":42},"changed_files":[".release/ducktyper-ci-terminal-evidence.md",".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/model.go","internal/localci/recovery.go","internal/localci/runner.go","internal/localci/server_evidence_bound_test.go","internal/localci/server_observer.go","internal/localci/server_policy.go","internal/localci/source_bound_test.go","internal/localci/store.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go","internal/runtimecutover/transition_test.go"],"version":"3.18.1","title":"Support bounded DuckTyper source custody and a scoped worker service","message":"Support bounded DuckTyper source custody and a scoped worker service","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":253,"number":28,"author":"matorclawson","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789782642,"updated":1789848255,"started":0,"finished":1789848255,"deploy_to":"","deploy_task":"","commit":"c2cfbfd129a3d59ff8ac8b015b14d1f19ea507fd","branch":"main","rerun_count":0,"ref":"refs/pull/133/merge","refspec":"principal/architect-operator-reliability-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/261499607?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/133","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":33},"changed_files":[".release/architect-acquisition-custody-continuation.md",".release/architect-binding-expiry-escalation.md",".release/architect-bootstrap-observation-expiry.md",".release/architect-canonical-facts.md",".release/architect-conversation-reconciliation.md",".release/architect-draft-utf8.md",".release/architect-exceptional-custodian-recovery.md",".release/architect-exceptional-executor.md",".release/architect-input-and-custody.md",".release/architect-missing-response.md",".release/architect-native-acquisition.md",".release/architect-native-bootstrap-proof.md",".release/architect-native-custody-export.md",".release/architect-native-partition-initialization.md",".release/architect-native-window-renewal.md",".release/architect-native-window.md",".release/architect-operator-observation.md",".release/architect-policy-admission.md",".release/architect-process-custody-lock.md",".release/architect-provider-callback-custody.md",".release/architect-recovery-observation.md",".release/architect-retirement-isolation.md",".release/architect-staged-native-recovery.md",".release/architect-stop-incarnation-fence.md",".release/architect-text-observation.md",".release/integrated-recovery-checkpoints.md",".release/isolated-provider-restoration.md",".release/native-provider-continuity.md",".release/provider-observation-isolation.md",".release/restricted-tool-execution.md",".release/standing-recovery-broker.md",".release/supervisor-custody-shutdown.md","cmd/zeo-bootstrap/main.go","cmd/zeo-bootstrap/native_acquire.go","cmd/zeo-bootstrap/native_acquire_observe_test.go","cmd/zeo-bootstrap/native_acquire_test.go","cmd/zeo-bootstrap/native_window.go","cmd/zeo-bootstrap/native_window_test.go","cmd/zeo/architect.go","cmd/zeo/architect_interaction.go","cmd/zeo/architect_interaction_test.go","cmd/zeo/architect_recovery.go","cmd/zeo/architect_recovery_test.go","cmd/zeo/architect_target.go","cmd/zeo/architect_test.go","cmd/zeo/architect_text.go","cmd/zeo/architect_text_test.go","cmd/zeo/ci_native.go","cmd/zeo/ci_native_bootstrap.go","cmd/zeo/main.go","cmd/zeo/principal.go","contracts/contracts_test.go","contracts/organization_attempt.schema.json","contracts/organization_topology_v2.schema.json","docs/acceptance/architect-bootstrap-operational-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/install-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-guest.sh","docs/acceptance/architect-bootstrap-operational-20260917/remove-host.sh","docs/acceptance/architect-bootstrap-operational-20260917/repository-gate.recipe.sh","docs/acceptance/architect-installer-reconciliation-20260918/continue-install.sh","docs/acceptance/architect-integrated-recovery-20260917/5247aeb-remaining-gates.recipe.sh","docs/acceptance/architect-integrated-recovery-20260917/c69ef28-repository-gate.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-native-bootstrap-20260917/repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/5ea50af-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/9a8a8d6-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/administrator-preflight.sh","docs/acceptance/architect-native-integration-20260918/df86b59-darwin-cross-build.recipe.sh","docs/acceptance/architect-native-integration-20260918/df86b59-repository-gate.recipe.sh","docs/acceptance/architect-native-integration-20260918/install-acquisition-tools.sh","docs/acceptance/architect-native-window-20260918/administrator-prepare.sh","docs/acceptance/architect-native-window-20260918/continue-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-attached.sh","docs/acceptance/architect-native-window-20260918/continue-guest-console.sh","docs/acceptance/architect-native-window-20260918/continue-guest-key-owners.sh","docs/acceptance/architect-native-window-20260918/continue-guest-quota.sh","docs/acceptance/architect-native-window-20260918/continue-preflight.sh","docs/acceptance/architect-native-window-20260918/continue-provisioned-acquisition.sh","docs/acceptance/architect-native-window-20260918/continue-zero.sh","docs/acceptance/architect-native-window-20260918/initialize-partition.sh","docs/acceptance/architect-native-window-20260918/inspect-acquisition-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-agent-window.sh","docs/acceptance/architect-native-window-20260918/inspect-attempt.sh","docs/acceptance/architect-native-window-20260918/inspect-container-failure.sh","docs/acceptance/architect-native-window-20260918/inspect-guest-ssh-key.sh","docs/acceptance/architect-native-window-20260918/inspect-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-diagnostic.sh","docs/acceptance/architect-native-window-20260918/prepare-agent-window.sh","docs/acceptance/architect-native-window-20260918/prepare-guest-console.sh","docs/acceptance/architect-native-window-20260918/prepare-headless-ssh.sh","docs/acceptance/architect-native-window-20260918/renew-disjoint-acquisition.sh","docs/acceptance/architect-native-window-20260918/renew-window.sh","docs/acceptance/architect-native-window-20260918/test-memory-preflight.sh","docs/acceptance/architect-overnight-integration-20260917/darwin-cross-build.recipe.sh","docs/acceptance/architect-overnight-integration-20260917/install-guest.sh","docs/acceptance/architect-overnight-integration-20260917/install-host.sh","docs/acceptance/architect-overnight-integration-20260917/repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-0a1ba27-repository-gate.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-darwin-cross-build.recipe.sh","docs/acceptance/architect-policy-admission-20260917/integrated-6a031ef-repository-gate.recipe.sh","docs/architect-execution-boundary.md","docs/architect-integrated-recovery-20260917.md","docs/architect-integrated-recovery-plan-20260917.md","docs/architect-operator-reliability-20260916.md","docs/architect-publication-review-20260919.md","docs/architect-standing-recovery-policy-20260917.md","docs/architect-supervisor-shutdown-20260917.md","docs/models/standing-recovery-protocol.md","internal/bootstraptools/native_acquire.go","internal/bootstraptools/native_acquire_local.go","internal/bootstraptools/native_acquire_local_test.go","internal/bootstraptools/native_acquire_observe.go","internal/bootstraptools/native_acquire_observe_test.go","internal/bootstraptools/native_acquire_supervision.go","internal/bootstraptools/native_acquire_supervision_test.go","internal/bootstraptools/native_acquire_test.go","internal/bootstraptools/native_window_acquisition_effectful.go","internal/bootstraptools/native_window_acquisition_effectful_test.go","internal/bootstraptools/native_window_acquisition_guard_resume.go","internal/bootstraptools/native_window_acquisition_guard_resume_test.go","internal/bootstraptools/native_window_acquisition_resume.go","internal/bootstraptools/native_window_acquisition_resume_test.go","internal/bootstraptools/native_window_agent.go","internal/bootstraptools/native_window_agent_policy.go","internal/bootstraptools/native_window_agent_policy_test.go","internal/bootstraptools/native_window_agent_test.go","internal/bootstraptools/native_window_allocate.go","internal/bootstraptools/native_window_allocate_test.go","internal/bootstraptools/native_window_attached_resume.go","internal/bootstraptools/native_window_backing.go","internal/bootstraptools/native_window_backing_test.go","internal/bootstraptools/native_window_guest.go","internal/bootstraptools/native_window_guest_continue.go","internal/bootstraptools/native_window_guest_continue_test.go","internal/bootstraptools/native_window_guest_key.go","internal/bootstraptools/native_window_guest_key_test.go","internal/bootstraptools/native_window_guest_test.go","internal/bootstraptools/native_window_monitor.go","internal/bootstraptools/native_window_monitor_test.go","internal/bootstraptools/native_window_observe.go","internal/bootstraptools/native_window_partition_guard.go","internal/bootstraptools/native_window_partition_guard_test.go","internal/bootstraptools/native_window_partition_resume.go","internal/bootstraptools/native_window_partition_resume_test.go","internal/bootstraptools/native_window_prepare.go","internal/bootstraptools/native_window_process.go","internal/bootstraptools/native_window_process_test.go","internal/bootstraptools/native_window_reconcile.go","internal/bootstraptools/native_window_reconcile_attached.go","internal/bootstraptools/native_window_reconcile_attached_test.go","internal/bootstraptools/native_window_reconcile_test.go","internal/bootstraptools/native_window_renew.go","internal/bootstraptools/native_window_renew_test.go","internal/bootstraptools/native_window_resume.go","internal/bootstraptools/native_window_resume_test.go","internal/bootstraptools/native_window_ssh.go","internal/bootstraptools/native_window_ssh_reconcile.go","internal/bootstraptools/native_window_ssh_reconcile_test.go","internal/bootstraptools/native_window_ssh_test.go","internal/bootstraptools/native_window_whole.go","internal/bootstraptools/native_window_whole_test.go","internal/bootstraptools/native_window_zero_resume.go","internal/bootstraptools/native_window_zero_resume_test.go","internal/bootstraptools/testdata/native-image-disk9.json","internal/bootstraptools/testdata/native-unpartitioned-disk9.json","internal/bootstraptools/testdata/native-whole-disk9.json","internal/boundedtool/arch_linux_amd64.go","internal/boundedtool/arch_linux_arm64.go","internal/boundedtool/containment_linux.go","internal/boundedtool/containment_other.go","internal/boundedtool/lifecycle_linux_test.go","internal/boundedtool/read.go","internal/boundedtool/runner_linux.go","internal/boundedtool/runner_linux_test.go","internal/boundedtool/types.go","internal/custodianrecovery/admission.go","internal/custodianrecovery/canonical.go","internal/custodianrecovery/offline_approval.go","internal/custodianrecovery/offline_approval_test.go","internal/custodianrecovery/process_continuity_test.go","internal/custodianrecovery/production.go","internal/custodianrecovery/production_combined_test.go","internal/custodianrecovery/production_test.go","internal/custodianrecovery/recovery.go","internal/custodianrecovery/recovery_test.go","internal/lifecycle/allocation_custody_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_test.go","internal/lifecycle/continuity_results.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/exceptional_recovery.go","internal/lifecycle/exceptional_recovery_test.go","internal/lifecycle/incarnation.go","internal/lifecycle/native_continuity_test.go","internal/lifecycle/native_descendant_boundary_test.go","internal/lifecycle/native_stop_boundary_test.go","internal/lifecycle/operator_observation.go","internal/lifecycle/operator_observation_test.go","internal/lifecycle/organization_binding.go","internal/lifecycle/provider_custody.go","internal/lifecycle/provider_operations.go","internal/lifecycle/provider_operations_test.go","internal/lifecycle/provider_shutdown.go","internal/lifecycle/provider_stop_fence_test.go","internal/lifecycle/provider_transition.go","internal/lifecycle/restoration_continuity_test.go","internal/lifecycle/rotation.go","internal/lifecycle/rotation_isolation_test.go","internal/lifecycle/store.go","internal/lifecycle/supervision.go","internal/lifecycle/types.go","internal/meetings/inspect_reviews.go","internal/meetings/inspect_reviews_test.go","internal/nativeci/bootstrap_proof.go","internal/nativeci/bootstrap_proof_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/protocol.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/operator/inspect.go","internal/operator/inspect_test.go","internal/operator/operations.go","internal/operator/protocol_test.go","internal/operator/recovery.go","internal/operator/recovery_test.go","internal/operator/store.go","internal/operatorinteraction/reconcile.go","internal/operatorinteraction/reconcile_test.go","internal/operatorinteraction/store.go","internal/operatorinteraction/store_test.go","internal/organization/binding_guard.go","internal/organization/checkpoint_fence.go","internal/organization/inspect_work.go","internal/organization/inspect_work_test.go","internal/organization/organization.go","internal/organization/topology.go","internal/organization/topology_test.go","internal/organization/work.go","internal/outcomes/inspect.go","internal/outcomes/inspect_test.go","internal/outcomes/store.go","internal/relay/exceptional_reconcile.go","internal/service/api.go","internal/service/architect.go","internal/service/architect_authority.go","internal/service/architect_recovery_visibility.go","internal/service/architect_recovery_visibility_test.go","internal/service/architect_test.go","internal/service/architect_visibility.go","internal/service/capacity.go","internal/service/coordinator.go","internal/service/endpoint_restore_ownership_test.go","internal/service/expired_binding_continuity_test.go","internal/service/native_recovery_adapter.go","internal/service/native_recovery_adapter_test.go","internal/service/operator.go","internal/service/provider_callback_shutdown_test.go","internal/service/recovery_admission.go","internal/service/recovery_admission_test.go","internal/service/recovery_configuration.go","internal/service/reliability_boundaries_test.go","internal/service/restoration_isolation_test.go","internal/service/restoration_obligations_test.go","internal/service/runtime_callbacks.go","internal/service/runtime_tasks.go","internal/service/shutdown.go","internal/service/standing_recovery.go","internal/service/standing_recovery_test.go","internal/service/startup_budget.go","internal/service/supervisor_isolation.go","internal/standingrecovery/canonical.go","internal/standingrecovery/canonical_test.go","internal/standingrecovery/detection.go","internal/standingrecovery/maintenance.go","internal/standingrecovery/native_attempt.go","internal/standingrecovery/native_attempt_test.go","internal/standingrecovery/operator_admission.go","internal/standingrecovery/protocol_model_test.go","internal/standingrecovery/recovery.go","internal/standingrecovery/recovery_test.go","internal/standingrecovery/supervisor.go","protocol/operator-v1.schema.json"],"pr_draft":true,"version":"3.18.1","title":"Architect interaction and fenced recovery of commissioned work","message":"Architect interaction and fenced recovery of commissioned work","timestamp":0,"sender":"matorclawson","author_email":""},{"id":247,"number":27,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789780405,"updated":1789783126,"started":0,"finished":1789783126,"deploy_to":"","deploy_task":"","commit":"997047cf901da898ceccc1a478e9542a553f2f69","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":29},"changed_files":[".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/source_bound_test.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go"],"pr_draft":true,"version":"3.18.1","title":"Share the fleet source limit across CI receipt executors","message":"Share the fleet source limit across CI receipt executors","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":242,"number":26,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789779048,"updated":1789780407,"started":0,"finished":1789780407,"deploy_to":"","deploy_task":"","commit":"23c5c2e49dc2698d37a8e240ae6cf02707da093d","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":27},"changed_files":[".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/source_bound_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go"],"pr_draft":true,"version":"3.18.1","title":"Share the fleet source limit across CI receipt executors","message":"Share the fleet source limit across CI receipt executors","timestamp":0,"sender":"rodriveracom","author_email":""},{"id":241,"number":25,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789778663,"updated":1789779050,"started":0,"finished":1789779050,"deploy_to":"","deploy_task":"","commit":"b5ceb9ae21ca984cdd14b6f2d3336db476cce388","branch":"main","rerun_count":0,"ref":"refs/pull/132/merge","refspec":"principal/ducktyper-ci-bounds-20260919:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/132","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":26},"changed_files":[".release/ducktyper-source-custody-bound.md","internal/cibounds/source.go","internal/delivery/server_lifecycle.go","internal/localci/blob.go","internal/localci/frozen.go","internal/localci/source_bound_test.go","internal/nativeci/blob.go","internal/nativeci/source_bound_test.go"],"pr_draft":true,"version":"3.18.1","title":"Share the fleet source limit across CI receipt executors","message":"Share the fleet source limit across CI receipt executors","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":170,"number":24,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789549529,"updated":1789549530,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"8305fd3cd3a5dfa47e7385b75e4c9531bc43f132","branch":"main","rerun_count":0,"ref":"refs/pull/131/merge","refspec":"principal/sow43-delivery-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/131","reviewed_by":"","reviewed":0,"changed_files":["cmd/zeo/ci_worker.go","docs/sow43-worker-transition-20260916.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","message":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","timestamp":0,"sender":"rodriveracom","author_email":""},{"id":168,"number":23,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789524292,"updated":1789549531,"started":0,"finished":1789549531,"deploy_to":"","deploy_task":"","commit":"aa7c028690a56e54838ccdb46c65424f6d371458","branch":"main","rerun_count":0,"ref":"refs/pull/131/merge","refspec":"principal/sow43-delivery-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/131","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":24},"changed_files":["cmd/zeo/ci_worker.go","docs/sow43-worker-transition-20260916.md","internal/localci/worker_admission_host.go","internal/localci/worker_admission_multi_test.go","internal/localci/worker_transition.go","internal/localci/worker_transition_host.go","internal/localci/worker_transition_host_test.go","internal/localci/worker_transition_test.go"],"version":"3.18.1","title":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","message":"SOW43: bounded multi-repository worker admission with verified label semantics and crash-proven transition","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":166,"number":22,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789523802,"updated":1789837916,"started":0,"finished":1789837916,"deploy_to":"","deploy_task":"","commit":"df65a6c714497e45f1b7b7ed8f25824173de0caa","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/df65a6c714497e45f1b7b7ed8f25824173de0caa","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":31},"changed_files":["cmd/zeo/actor_outcome.go","docs/operator-overnight-window-20260916.md","internal/lifecycle/outcome_window.go","internal/lifecycle/outcome_window_test.go","internal/lifecycle/types.go","internal/service/outcome_admission.go","internal/service/overnight_admission_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #130 from rodriveracom/principal/overnight-window-20260916\n\nSupport an explicit eight-hour Operator outcome window bounded by ownership","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":164,"number":21,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789523733,"updated":1789523734,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"37b08d196854e115df864690c56141cfa83ee695","branch":"main","rerun_count":0,"ref":"refs/pull/130/merge","refspec":"principal/overnight-window-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/130","reviewed_by":"","reviewed":0,"changed_files":["cmd/zeo/actor_outcome.go","docs/operator-overnight-window-20260916.md","internal/lifecycle/outcome_window.go","internal/lifecycle/outcome_window_test.go","internal/lifecycle/types.go","internal/service/outcome_admission.go","internal/service/overnight_admission_test.go"],"version":"3.18.1","title":"Support an explicit eight-hour Operator outcome window bounded by ownership","message":"Support an explicit eight-hour Operator outcome window bounded by ownership","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":161,"number":20,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789521614,"updated":1789523803,"started":0,"finished":1789523803,"deploy_to":"","deploy_task":"","commit":"b16135b35c7b667d8ab77ef5e3f2fc9693d1d148","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/b16135b35c7b667d8ab77ef5e3f2fc9693d1d148","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":22},"changed_files":["cmd/zeo/actor_outcome.go","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_rotation_reconcile.go","cmd/zeo/principal_rotation_reconcile_test.go","cmd/zeo/principal_test.go","docs/operator-console-rotation-recovery-20260916.md","docs/operator-execution-continuity-20260916.md","internal/capabilities/capabilities.go","internal/capabilities/dispatch_test.go","internal/lifecycle/claude.go","internal/lifecycle/continuity_results.go","internal/lifecycle/continuity_results_test.go","internal/lifecycle/controller.go","internal/lifecycle/controller_test.go","internal/lifecycle/outcome_dispatch.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/relay/authority.go","internal/relay/rotation_reconcile.go","internal/relay/rotation_reconcile_test.go","internal/service/coordinator.go","internal/service/outcome_admission.go","internal/service/outcome_admission_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #129 from rodriveracom/principal/coordinator-continuity-20260916\n\nCoordinator continuity: outcome dispatch admission, receipt compatibility, late-result retention, relay rotation reconcile","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":160,"number":19,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789520886,"updated":1789520887,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"313ce860ee7af995c5571d91dbd0ba68f89db9f2","branch":"main","rerun_count":0,"ref":"refs/pull/129/merge","refspec":"principal/coordinator-continuity-20260916:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/129","reviewed_by":"","reviewed":0,"changed_files":["cmd/zeo/actor_outcome.go","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_rotation_reconcile.go","cmd/zeo/principal_rotation_reconcile_test.go","cmd/zeo/principal_test.go","docs/operator-console-rotation-recovery-20260916.md","docs/operator-execution-continuity-20260916.md","internal/capabilities/capabilities.go","internal/capabilities/dispatch_test.go","internal/lifecycle/claude.go","internal/lifecycle/continuity_results.go","internal/lifecycle/continuity_results_test.go","internal/lifecycle/controller.go","internal/lifecycle/controller_test.go","internal/lifecycle/outcome_dispatch.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/relay/authority.go","internal/relay/rotation_reconcile.go","internal/relay/rotation_reconcile_test.go","internal/service/coordinator.go","internal/service/outcome_admission.go","internal/service/outcome_admission_test.go"],"version":"3.18.1","title":"Coordinator continuity: outcome dispatch admission, receipt compatibility, late-result retention, relay rotation reconcile","message":"Coordinator continuity: outcome dispatch admission, receipt compatibility, late-result retention, relay rotation reconcile","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":156,"number":18,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789504252,"updated":1789504253,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"3dc26342612bc92d614b0280571d2d573ab053c0","branch":"main","rerun_count":0,"ref":"refs/pull/128/merge","refspec":"principal/console-terminal-v6b-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/128","reviewed_by":"","reviewed":0,"changed_files":[".release/console-receipt-repair.md","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_console_terminal_darwin.go","cmd/zeo/principal_console_terminal_other.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_console_ui.go","cmd/zeo/principal_console_ui_test.go","internal/lifecycle/actor_receipt_frame.go","internal/lifecycle/claude.go","internal/lifecycle/console_repair_contract_test.go","internal/lifecycle/console_repair_test.go"],"version":"3.18.1","title":"Deliver console terminal V4-V6 repairs for review","message":"Deliver console terminal V4-V6 repairs for review","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":153,"number":17,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789503776,"updated":1789503778,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"52f7d2601ef49dbbb80245812fbe58055892508c","branch":"main","rerun_count":0,"ref":"refs/pull/127/merge","refspec":"principal/console-terminal-v6-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/127","reviewed_by":"","reviewed":0,"changed_files":[".release/console-receipt-repair.md","cmd/zeo/principal.go","cmd/zeo/principal_console_commands.go","cmd/zeo/principal_console_terminal_darwin.go","cmd/zeo/principal_console_terminal_other.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_console_ui.go","cmd/zeo/principal_console_ui_test.go","internal/lifecycle/actor_receipt_frame.go","internal/lifecycle/claude.go","internal/lifecycle/console_repair_contract_test.go","internal/lifecycle/console_repair_test.go"],"version":"3.18.1","title":"Deliver console terminal V4-V6 repairs for review","message":"Deliver console terminal V4-V6 repairs for review","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":151,"number":16,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789500486,"updated":1789521616,"started":0,"finished":1789521616,"deploy_to":"","deploy_task":"","commit":"20a700143d41f3f24a98302a71dd783aa04948d5","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/20a700143d41f3f24a98302a71dd783aa04948d5","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":20},"changed_files":[".release/principal-live-succession.md","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_stop.go","cmd/zeo/principal_test.go","internal/lifecycle/actor_text_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/controller.go","internal/lifecycle/store.go","internal/lifecycle/types.go"],"version":"3.18.1","title":"","message":"Merge pull request #126 from rodriveracom/principal/runtime-succession-20260915\n\nSupport live Principal succession through the managed terminal","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":149,"number":15,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789497266,"updated":1789497267,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"1d27a904e29607d274f7db4ece9505ee361738e1","branch":"main","rerun_count":0,"ref":"refs/pull/126/merge","refspec":"principal/runtime-succession-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/126","reviewed_by":"","reviewed":0,"changed_files":[".release/principal-live-succession.md","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_console_test.go","cmd/zeo/principal_stop.go","cmd/zeo/principal_test.go","internal/lifecycle/actor_text_test.go","internal/lifecycle/claude.go","internal/lifecycle/codex.go","internal/lifecycle/controller.go","internal/lifecycle/store.go","internal/lifecycle/types.go"],"version":"3.18.1","title":"Support live Principal succession through the managed terminal","message":"Support live Principal succession through the managed terminal","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":146,"number":14,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789489806,"updated":1789497268,"started":0,"finished":1789497268,"deploy_to":"","deploy_task":"","commit":"3821f79fe6c79f4b6d85a9d3b40e411b12b1f7e4","branch":"main","rerun_count":0,"ref":"refs/pull/126/merge","refspec":"principal/runtime-succession-20260915:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/126","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":15},"changed_files":[".release/principal-live-succession.md","cmd/zeo/main.go","cmd/zeo/principal.go","cmd/zeo/principal_stop.go","cmd/zeo/principal_test.go"],"version":"3.18.1","title":"Support live Principal succession through the managed terminal","message":"Support live Principal succession through the managed terminal","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":143,"number":13,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789484353,"updated":1789500487,"started":0,"finished":1789500487,"deploy_to":"","deploy_task":"","commit":"6d4e9c053bd430f0725bbfab8d2fe773f306b23c","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/6d4e9c053bd430f0725bbfab8d2fe773f306b23c","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":16},"changed_files":[".release/native-custody-and-ci-diagnostics.md","cmd/zeo/ci_native.go","cmd/zeo/ci_native_custody.go","internal/delivery/github_client.go","internal/delivery/token_exchange_diagnostic_test.go","internal/nativeci/custody_offline.go","internal/nativeci/custody_offline_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/runtimecutover/crash_recovery_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #125 from rodriveracom/master/runtime-woodpecker-20260914\n\nComplete native custody tools and repair CI qualification timing","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"},{"id":140,"number":12,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789483215,"updated":1789483217,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"dae4a6dc518a35fb21e09f251923ae83054db611","branch":"main","rerun_count":0,"ref":"refs/pull/125/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/125","reviewed_by":"","reviewed":0,"changed_files":[".release/native-custody-and-ci-diagnostics.md","cmd/zeo/ci_native.go","cmd/zeo/ci_native_custody.go","internal/delivery/github_client.go","internal/delivery/token_exchange_diagnostic_test.go","internal/nativeci/custody_offline.go","internal/nativeci/custody_offline_test.go","internal/nativeci/custody_qualification.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/runtimecutover/crash_recovery_test.go"],"version":"3.18.1","title":"Complete native custody tools and repair CI qualification timing","message":"Complete native custody tools and repair CI qualification timing","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":137,"number":11,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789482061,"updated":1789484355,"started":0,"finished":1789484355,"deploy_to":"","deploy_task":"","commit":"23f608f071ecc2d76c52e730a91afb99232d1b59","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/23f608f071ecc2d76c52e730a91afb99232d1b59","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":13},"changed_files":[".github/workflows/inference-native-engine-v2.yml",".release/codex-expired-status-transport.md",".release/codex-queued-acknowledgment.md",".release/durable-inference-outcomes.md",".release/empty-evidence-refusal-proof.md",".release/evidence-assessment-guidance.md",".release/evidence-bounded-thinking-profile.md",".release/evidence-qwen-sampling-profile.md",".release/evidence-rationale-before-assessment.md",".release/evidence-rejected-turn-queue-recovery.md",".release/evidence-source-citation-bounds.md",".release/inference-bounded-qualification-generations.md",".release/inference-codex-command-serialization.md",".release/inference-codex-malformed-receipt.md",".release/inference-codex-poll-fence.md",".release/inference-host-memory-bytes.md",".release/inference-host-revocation-command.md",".release/inference-job-filesystem-boundary.md",".release/inference-literal-claim-guidance.md",".release/inference-metal-aggregate-accounting.md",".release/inference-native-metal-custody.md",".release/inference-outcome-path-boundary.md",".release/inference-private-endpoint-retirement.md",".release/inference-profile-backend.md",".release/inference-qualified-output-request.md",".release/inference-resource-profile-binding.md",".release/inference-resource-reservations.md",".release/inference-resource-restart-proof.md",".release/inference-retirement-canonical-proof.md",".release/inference-scheduled-observation.md",".release/inference-shared-host-pool.md",".release/qwen35-research-model.md",".release/qwen35-sampling-comparison.md",".release/staged-recovery-boundary-test.md",".release/uncached-model-validation.md","cmd/zeo/inference.go","cmd/zeo/inference_revoke_test.go","cmd/zeo/main.go","internal/evidencemap/assessment_guidance.go","internal/evidencemap/map.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/evidence_citations.go","internal/inferenceadapter/evidence_citations_test.go","internal/inferenceadapter/evidence_empty_test.go","internal/inferenceadapter/evidence_format.go","internal/inferenceadapter/evidence_format_test.go","internal/inferenceadapter/evidence_qwen35_sampling_test.go","internal/inferenceadapter/evidence_reasoning_test.go","internal/inferenceadapter/evidence_sampling.go","internal/inferenceadapter/evidence_sampling_test.go","internal/inferenceadapter/response.go","internal/lifecycle/codex.go","internal/lifecycle/codex_dispatch.go","internal/lifecycle/codex_dispatch_test.go","internal/lifecycle/codex_expired_status_test.go","internal/lifecycle/codex_poll_fence_test.go","internal/lifecycle/codex_queue_timer_test.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_terminal_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_backend.go","internal/lifecycle/evidence_backend_test.go","internal/lifecycle/evidence_canary_capacity.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_test.go","internal/lifecycle/evidence_host_memory.go","internal/lifecycle/evidence_host_memory_test.go","internal/lifecycle/evidence_host_pool.go","internal/lifecycle/evidence_host_pool_test.go","internal/lifecycle/evidence_job_path_test.go","internal/lifecycle/evidence_metal_host_test.go","internal/lifecycle/evidence_model_policy.go","internal/lifecycle/evidence_model_policy_test.go","internal/lifecycle/evidence_observation.go","internal/lifecycle/evidence_observation_test.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_qwen35_sampling_test.go","internal/lifecycle/evidence_read_darwin.go","internal/lifecycle/evidence_read_linux.go","internal/lifecycle/evidence_read_test.go","internal/lifecycle/evidence_reasoning.go","internal/lifecycle/evidence_reasoning_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_resources_test.go","internal/lifecycle/evidence_sampling_test.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_schedule_test.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/malformed_receipt.go","internal/lifecycle/malformed_receipt_test.go","internal/lifecycle/staffing_resource.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/runtimecutover/crash_recovery_test.go","internal/service/coordinator.go"],"version":"3.18.1","title":"","message":"Merge pull request #123 from rodriveracom/master/runtime-inference-routine-20260913\n\nAdd bounded local inference operation and actor consumption","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":134,"number":10,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789481836,"updated":1789481837,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"60e10dc8acaa096086dbc8210a53922fe555826c","branch":"main","rerun_count":0,"ref":"refs/pull/123/merge","refspec":"master/runtime-inference-routine-20260913:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/123","reviewed_by":"","reviewed":0,"changed_files":[".github/workflows/inference-native-engine-v2.yml",".release/codex-expired-status-transport.md",".release/codex-queued-acknowledgment.md",".release/durable-inference-outcomes.md",".release/empty-evidence-refusal-proof.md",".release/evidence-assessment-guidance.md",".release/evidence-bounded-thinking-profile.md",".release/evidence-qwen-sampling-profile.md",".release/evidence-rationale-before-assessment.md",".release/evidence-rejected-turn-queue-recovery.md",".release/evidence-source-citation-bounds.md",".release/inference-bounded-qualification-generations.md",".release/inference-codex-command-serialization.md",".release/inference-codex-malformed-receipt.md",".release/inference-codex-poll-fence.md",".release/inference-host-memory-bytes.md",".release/inference-host-revocation-command.md",".release/inference-job-filesystem-boundary.md",".release/inference-literal-claim-guidance.md",".release/inference-metal-aggregate-accounting.md",".release/inference-native-metal-custody.md",".release/inference-outcome-path-boundary.md",".release/inference-private-endpoint-retirement.md",".release/inference-profile-backend.md",".release/inference-qualified-output-request.md",".release/inference-resource-profile-binding.md",".release/inference-resource-reservations.md",".release/inference-resource-restart-proof.md",".release/inference-retirement-canonical-proof.md",".release/inference-scheduled-observation.md",".release/inference-shared-host-pool.md",".release/qwen35-research-model.md",".release/qwen35-sampling-comparison.md",".release/staged-recovery-boundary-test.md",".release/uncached-model-validation.md","cmd/zeo/inference.go","cmd/zeo/inference_revoke_test.go","cmd/zeo/main.go","internal/evidencemap/assessment_guidance.go","internal/evidencemap/map.go","internal/inferenceadapter/adapter.go","internal/inferenceadapter/evidence_citations.go","internal/inferenceadapter/evidence_citations_test.go","internal/inferenceadapter/evidence_empty_test.go","internal/inferenceadapter/evidence_format.go","internal/inferenceadapter/evidence_format_test.go","internal/inferenceadapter/evidence_qwen35_sampling_test.go","internal/inferenceadapter/evidence_reasoning_test.go","internal/inferenceadapter/evidence_sampling.go","internal/inferenceadapter/evidence_sampling_test.go","internal/inferenceadapter/response.go","internal/lifecycle/codex.go","internal/lifecycle/codex_dispatch.go","internal/lifecycle/codex_dispatch_test.go","internal/lifecycle/codex_expired_status_test.go","internal/lifecycle/codex_poll_fence_test.go","internal/lifecycle/codex_queue_timer_test.go","internal/lifecycle/codex_terminal.go","internal/lifecycle/codex_terminal_test.go","internal/lifecycle/controller.go","internal/lifecycle/endpoint_retirement.go","internal/lifecycle/endpoint_retirement_test.go","internal/lifecycle/evidence_assignment.go","internal/lifecycle/evidence_assignment_test.go","internal/lifecycle/evidence_backend.go","internal/lifecycle/evidence_backend_test.go","internal/lifecycle/evidence_canary_capacity.go","internal/lifecycle/evidence_delivery_test.go","internal/lifecycle/evidence_generation.go","internal/lifecycle/evidence_generation_test.go","internal/lifecycle/evidence_host_memory.go","internal/lifecycle/evidence_host_memory_test.go","internal/lifecycle/evidence_host_pool.go","internal/lifecycle/evidence_host_pool_test.go","internal/lifecycle/evidence_job_path_test.go","internal/lifecycle/evidence_metal_host_test.go","internal/lifecycle/evidence_model_policy.go","internal/lifecycle/evidence_model_policy_test.go","internal/lifecycle/evidence_observation.go","internal/lifecycle/evidence_observation_test.go","internal/lifecycle/evidence_outcome.go","internal/lifecycle/evidence_outcome_test.go","internal/lifecycle/evidence_ownership.go","internal/lifecycle/evidence_qwen35_sampling_test.go","internal/lifecycle/evidence_read_darwin.go","internal/lifecycle/evidence_read_linux.go","internal/lifecycle/evidence_read_test.go","internal/lifecycle/evidence_reasoning.go","internal/lifecycle/evidence_reasoning_test.go","internal/lifecycle/evidence_resources.go","internal/lifecycle/evidence_resources_test.go","internal/lifecycle/evidence_sampling_test.go","internal/lifecycle/evidence_schedule.go","internal/lifecycle/evidence_schedule_test.go","internal/lifecycle/evidence_transaction.go","internal/lifecycle/evidence_worker.go","internal/lifecycle/malformed_receipt.go","internal/lifecycle/malformed_receipt_test.go","internal/lifecycle/staffing_resource.go","internal/lifecycle/store.go","internal/lifecycle/types.go","internal/runtimecutover/crash_recovery_test.go","internal/service/coordinator.go"],"version":"3.18.1","title":"Add bounded local inference operation and actor consumption","message":"Add bounded local inference operation and actor consumption","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":133,"number":9,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789481421,"updated":1789482063,"started":0,"finished":1789482063,"deploy_to":"","deploy_task":"","commit":"0b3d64ff31fd61c6abf04150114c12c8f270441b","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/0b3d64ff31fd61c6abf04150114c12c8f270441b","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":11},"changed_files":[".github/workflows/operator-native.yml",".release/go-only-branch-reconciliation-20260912.md","Makefile","app/Operator/OperatorCalendarRecording.swift","app/Operator/OperatorCapturedSource.swift","app/Operator/OperatorControls.swift","app/Operator/OperatorDocument.swift","app/Operator/OperatorDocumentAssets.swift","app/Operator/OperatorDocumentExport.swift","app/Operator/OperatorDocumentStore.swift","app/Operator/OperatorLocalCapabilities.swift","app/Operator/OperatorMeetingCapture.swift","app/Operator/OperatorMeetingSession.swift","app/Operator/OperatorPromotionBodies.swift","app/Operator/OperatorPromotionExecutor.swift","app/Operator/OperatorPromotionGateway.swift","app/Operator/OperatorPromotionNativeHistory.swift","app/Operator/OperatorPromotionPlan.swift","app/Operator/OperatorPromotionPreview.swift","app/Operator/OperatorPromotionRecoveryStatus.swift","app/Operator/OperatorPromotionUndo.swift","app/Operator/OperatorPromotionUndoUI.swift","app/Operator/OperatorRecordingContext.swift","app/Operator/OperatorRecordingExcerpt.swift","app/Operator/OperatorRecordingPlayer.swift","app/Operator/OperatorRichAttachments.swift","app/Operator/OperatorRichEditor.swift","app/Operator/OperatorShell.swift","app/Operator/OperatorSourceActions.swift","app/Operator/OperatorSourceGateway.swift","app/Operator/OperatorSourceResolution.swift","app/Operator/OperatorSourceSelection.swift","app/Operator/OperatorSummaryInsertion.swift","app/Operator/OperatorTaskLinks.swift","app/Operator/OperatorTranscriptCorrection.swift","app/Operator/OperatorTranscriptCorrectionField.swift","app/Operator/OperatorTranscriptReview.swift","app/Operator/OperatorWorkViews.swift","app/Operator/OperatorWorkspace.swift","app/Operator/OperatorWorkspaceMigration.swift","app/Operator/OperatorWorkspaceViews.swift","app/Operator/OperatorWritingCapture.swift","app/Operator/OperatorWritingClipboard.swift","app/Operator/OperatorWritingDictation.swift","app/Operator/OperatorWritingGateway.swift","app/Operator/OperatorWritingPromotion.swift","app/Operator/OperatorWritingSource.swift","app/Operator/OperatorWritingSync.swift","app/Operator/test-legacy-writing-v1.sh","app/Operator/test-legacy-writing-v2.sh","app/Operator/test-summary-insertion-v1.sh","app/Operator/test-summary-insertion-v2.sh","app/Operator/test-summary-insertion-v3.sh","app/Operator/test-writing-dictation-v1.sh","app/Operator/test-writing-dictation-v2.sh","app/OperatorTests/OperatorCaptureTests.swift","app/OperatorTests/OperatorDocumentTests.swift","app/OperatorTests/OperatorLegacyWritingIntegrationTests.swift","app/OperatorTests/OperatorMeetingSessionTests.swift","app/OperatorTests/OperatorMeetingTranscriptionSessionTests.swift","app/OperatorTests/OperatorPromotionIntegrationTests.swift","app/OperatorTests/OperatorPromotionTests.swift","app/OperatorTests/OperatorSourceGatewayTests.swift","app/OperatorTests/OperatorSourceTests.swift","app/OperatorTests/OperatorSummaryInsertionTests.swift","app/OperatorTests/OperatorTranscriptCorrectionFieldTests.swift","app/OperatorTests/OperatorWorkspaceMigrationTests.swift","app/OperatorTests/OperatorWorkspaceTests.swift","app/OperatorTests/OperatorWritingDictationTests.swift","app/Support/InstallerLayout.swift","app/Support/InstallerLayoutTests.swift","app/Support/test-installer-layout-venues-v1.sh","app/Support/test-installer-layout-venues-v2.sh","app/ZEOPlayground/Meeting/LiveSpeechTranscriber.swift","app/ZEOPlayground/Meeting/LocalRecordingTranscriber.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudio.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudioFile.swift","app/ZEOPlayground/Meeting/MeetingArchivedTranscriber.swift","app/ZEOPlayground/Meeting/MeetingAudioArchive.swift","app/ZEOPlayground/Meeting/MeetingAudioPlayback.swift","app/ZEOPlayground/Meeting/MeetingCapture.swift","app/ZEOPlayground/Meeting/MeetingFinalization.swift","app/ZEOPlayground/Meeting/MeetingLiveTranscriptionRelay.swift","app/ZEOPlayground/Meeting/MeetingRecord.swift","app/ZEOPlayground/Meeting/MeetingStore.swift","app/ZEOPlayground/Meeting/MeetingSummary.swift","app/ZEOPlayground/Meeting/MeetingSummaryRuntime.swift","app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift","app/ZEOPlayground/Meeting/MeetingTranscriptWriter.swift","app/ZEOPlayground/Meeting/MeetingTranscriptionJob.swift","app/ZEOPlayground/Voice/VoiceCapture.swift","app/ZEOPlayground/test-live-speech-transcriber-v2.sh","app/ZEOPlayground/test-local-summary-v3.sh","app/ZEOPlayground/test-playground-v14.sh","app/ZEOPlayground/test-recording-transcriber-v3.sh","app/ZEOPlaygroundTests/LiveSpeechTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingArchivedAudioTests.swift","app/ZEOPlaygroundTests/MeetingArchivedTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingAudioArchiveTests.swift","app/ZEOPlaygroundTests/MeetingAudioPlaybackTests.swift","app/ZEOPlaygroundTests/MeetingFinalizationTests.swift","app/ZEOPlaygroundTests/MeetingImportTests.swift","app/ZEOPlaygroundTests/MeetingStartupTests.swift","app/ZEOPlaygroundTests/MeetingStoreTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptVersionTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptWriterTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptionJobTests.swift","app/ZEOPlaygroundTests/RecordingCompanionTests.swift","app/ZEOPlaygroundTests/VoiceCaptureLifecycleTests.swift","docs/migration/installer-layout-abi-review-20260912-v1.md","docs/migration/installer-layout-abi-review-20260912-v2.md","docs/migration/installer-layout-abi-review-20260912-v3.md","docs/migration/installer-layout-abi-review-20260912-v4.md","docs/migration/installer-layout-abi-review-20260912-v5.md","docs/migration/installer-layout-abi-review-20260912-v6.md","docs/migration/installer-layout-abi-review-20260912-v7.md","docs/migration/installer-layout-abi-review-20260912-v8.md","docs/migration/installer-layout-swift-sdk-20260912-v1.md","docs/migration/installer-layout-swift-sdk-20260912-v2.md","docs/migration/installer-layout-swift-sdk-20260912-v3.md","docs/migration/installer-layout-swift-sdk-20260912-v4.md","docs/migration/installer-layout-swift-sdk-20260912-v5.md","docs/migration/installer-layout-swift-sdk-20260912-v6.md","docs/migration/internal-operations-integration-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v2.md","docs/migration/internal-operations-integration-review-20260912-v3.md","docs/migration/internal-operations-renderer-prerequisite-20260912-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","docs/migration/operator-shell-expression-decomposition-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v2.md"],"version":"3.18.1","title":"","message":"Merge pull request #113 from rodriveracom/principal/runtime-go-only-reconciliation-20260912-v2\n\nIntegrate Swift app workflows and qualify the native installer","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":131,"number":8,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"pending","errors":null,"created":1789481188,"updated":1789481189,"started":0,"finished":0,"deploy_to":"","deploy_task":"","commit":"b669ecefdfc19066f764acaa3eb0fb24d08456a9","branch":"main","rerun_count":0,"ref":"refs/pull/113/merge","refspec":"principal/runtime-go-only-reconciliation-20260912-v2:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/113","reviewed_by":"","reviewed":0,"changed_files":[".github/workflows/operator-native.yml",".release/go-only-branch-reconciliation-20260912.md","Makefile","app/Operator/OperatorCalendarRecording.swift","app/Operator/OperatorCapturedSource.swift","app/Operator/OperatorControls.swift","app/Operator/OperatorDocument.swift","app/Operator/OperatorDocumentAssets.swift","app/Operator/OperatorDocumentExport.swift","app/Operator/OperatorDocumentStore.swift","app/Operator/OperatorLocalCapabilities.swift","app/Operator/OperatorMeetingCapture.swift","app/Operator/OperatorMeetingSession.swift","app/Operator/OperatorPromotionBodies.swift","app/Operator/OperatorPromotionExecutor.swift","app/Operator/OperatorPromotionGateway.swift","app/Operator/OperatorPromotionNativeHistory.swift","app/Operator/OperatorPromotionPlan.swift","app/Operator/OperatorPromotionPreview.swift","app/Operator/OperatorPromotionRecoveryStatus.swift","app/Operator/OperatorPromotionUndo.swift","app/Operator/OperatorPromotionUndoUI.swift","app/Operator/OperatorRecordingContext.swift","app/Operator/OperatorRecordingExcerpt.swift","app/Operator/OperatorRecordingPlayer.swift","app/Operator/OperatorRichAttachments.swift","app/Operator/OperatorRichEditor.swift","app/Operator/OperatorShell.swift","app/Operator/OperatorSourceActions.swift","app/Operator/OperatorSourceGateway.swift","app/Operator/OperatorSourceResolution.swift","app/Operator/OperatorSourceSelection.swift","app/Operator/OperatorSummaryInsertion.swift","app/Operator/OperatorTaskLinks.swift","app/Operator/OperatorTranscriptCorrection.swift","app/Operator/OperatorTranscriptCorrectionField.swift","app/Operator/OperatorTranscriptReview.swift","app/Operator/OperatorWorkViews.swift","app/Operator/OperatorWorkspace.swift","app/Operator/OperatorWorkspaceMigration.swift","app/Operator/OperatorWorkspaceViews.swift","app/Operator/OperatorWritingCapture.swift","app/Operator/OperatorWritingClipboard.swift","app/Operator/OperatorWritingDictation.swift","app/Operator/OperatorWritingGateway.swift","app/Operator/OperatorWritingPromotion.swift","app/Operator/OperatorWritingSource.swift","app/Operator/OperatorWritingSync.swift","app/Operator/test-legacy-writing-v1.sh","app/Operator/test-legacy-writing-v2.sh","app/Operator/test-summary-insertion-v1.sh","app/Operator/test-summary-insertion-v2.sh","app/Operator/test-summary-insertion-v3.sh","app/Operator/test-writing-dictation-v1.sh","app/Operator/test-writing-dictation-v2.sh","app/OperatorTests/OperatorCaptureTests.swift","app/OperatorTests/OperatorDocumentTests.swift","app/OperatorTests/OperatorLegacyWritingIntegrationTests.swift","app/OperatorTests/OperatorMeetingSessionTests.swift","app/OperatorTests/OperatorMeetingTranscriptionSessionTests.swift","app/OperatorTests/OperatorPromotionIntegrationTests.swift","app/OperatorTests/OperatorPromotionTests.swift","app/OperatorTests/OperatorSourceGatewayTests.swift","app/OperatorTests/OperatorSourceTests.swift","app/OperatorTests/OperatorSummaryInsertionTests.swift","app/OperatorTests/OperatorTranscriptCorrectionFieldTests.swift","app/OperatorTests/OperatorWorkspaceMigrationTests.swift","app/OperatorTests/OperatorWorkspaceTests.swift","app/OperatorTests/OperatorWritingDictationTests.swift","app/Support/InstallerLayout.swift","app/Support/InstallerLayoutTests.swift","app/Support/test-installer-layout-venues-v1.sh","app/Support/test-installer-layout-venues-v2.sh","app/ZEOPlayground/Meeting/LiveSpeechTranscriber.swift","app/ZEOPlayground/Meeting/LocalRecordingTranscriber.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudio.swift","app/ZEOPlayground/Meeting/MeetingArchivedAudioFile.swift","app/ZEOPlayground/Meeting/MeetingArchivedTranscriber.swift","app/ZEOPlayground/Meeting/MeetingAudioArchive.swift","app/ZEOPlayground/Meeting/MeetingAudioPlayback.swift","app/ZEOPlayground/Meeting/MeetingCapture.swift","app/ZEOPlayground/Meeting/MeetingFinalization.swift","app/ZEOPlayground/Meeting/MeetingLiveTranscriptionRelay.swift","app/ZEOPlayground/Meeting/MeetingRecord.swift","app/ZEOPlayground/Meeting/MeetingStore.swift","app/ZEOPlayground/Meeting/MeetingSummary.swift","app/ZEOPlayground/Meeting/MeetingSummaryRuntime.swift","app/ZEOPlayground/Meeting/MeetingTranscriptVersions.swift","app/ZEOPlayground/Meeting/MeetingTranscriptWriter.swift","app/ZEOPlayground/Meeting/MeetingTranscriptionJob.swift","app/ZEOPlayground/Voice/VoiceCapture.swift","app/ZEOPlayground/test-live-speech-transcriber-v2.sh","app/ZEOPlayground/test-local-summary-v3.sh","app/ZEOPlayground/test-playground-v14.sh","app/ZEOPlayground/test-recording-transcriber-v3.sh","app/ZEOPlaygroundTests/LiveSpeechTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingArchivedAudioTests.swift","app/ZEOPlaygroundTests/MeetingArchivedTranscriberSmoke.swift","app/ZEOPlaygroundTests/MeetingAudioArchiveTests.swift","app/ZEOPlaygroundTests/MeetingAudioPlaybackTests.swift","app/ZEOPlaygroundTests/MeetingFinalizationTests.swift","app/ZEOPlaygroundTests/MeetingImportTests.swift","app/ZEOPlaygroundTests/MeetingStartupTests.swift","app/ZEOPlaygroundTests/MeetingStoreTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptVersionTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptWriterTests.swift","app/ZEOPlaygroundTests/MeetingTranscriptionJobTests.swift","app/ZEOPlaygroundTests/RecordingCompanionTests.swift","app/ZEOPlaygroundTests/VoiceCaptureLifecycleTests.swift","docs/migration/installer-layout-abi-review-20260912-v1.md","docs/migration/installer-layout-abi-review-20260912-v2.md","docs/migration/installer-layout-abi-review-20260912-v3.md","docs/migration/installer-layout-abi-review-20260912-v4.md","docs/migration/installer-layout-abi-review-20260912-v5.md","docs/migration/installer-layout-abi-review-20260912-v6.md","docs/migration/installer-layout-abi-review-20260912-v7.md","docs/migration/installer-layout-abi-review-20260912-v8.md","docs/migration/installer-layout-swift-sdk-20260912-v1.md","docs/migration/installer-layout-swift-sdk-20260912-v2.md","docs/migration/installer-layout-swift-sdk-20260912-v3.md","docs/migration/installer-layout-swift-sdk-20260912-v4.md","docs/migration/installer-layout-swift-sdk-20260912-v5.md","docs/migration/installer-layout-swift-sdk-20260912-v6.md","docs/migration/internal-operations-integration-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v1.md","docs/migration/internal-operations-integration-review-20260912-v2.md","docs/migration/internal-operations-integration-review-20260912-v3.md","docs/migration/internal-operations-renderer-prerequisite-20260912-v1.md","docs/migration/operator-native-workflow-validation-20260912-v1.md","docs/migration/operator-shell-expression-decomposition-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v1.md","docs/migration/operator-shell-expression-review-20260912-v2.md"],"version":"3.18.1","title":"Integrate Swift app workflows and qualify the native installer","message":"Integrate Swift app workflows and qualify the native installer","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":128,"number":7,"author":"profrod-principal","parent":0,"event":"push","event_reason":null,"status":"canceled","errors":null,"created":1789480382,"updated":1789481423,"started":0,"finished":1789481423,"deploy_to":"","deploy_task":"","commit":"a0b4f9741587fde1db9a40d7bb13966406952a52","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/a0b4f9741587fde1db9a40d7bb13966406952a52","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":9},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/source_bundle.go","internal/localci/source_bundle_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/cleanup_diagnostic.go","internal/nativecontroller/cleanup_diagnostic_test.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/publish/publish.go","internal/publish/publish_test.go","internal/publish/source_bundle_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"","message":"Merge pull request #124 from rodriveracom/master/runtime-woodpecker-20260914\n\nQualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":"mator+principal@aiautomators.club"},{"id":114,"number":5,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789436913,"updated":1789483217,"started":0,"finished":1789483217,"deploy_to":"","deploy_task":"","commit":"fc7674464271bf336b9e6a3a6bd31b3dc7016f3d","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":12},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/source_bundle.go","internal/localci/source_bundle_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/cleanup_diagnostic.go","internal/nativecontroller/cleanup_diagnostic_test.go","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/publish/publish.go","internal/publish/publish_test.go","internal/publish/source_bundle_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":111,"number":4,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789435480,"updated":1789436914,"started":0,"finished":1789436914,"deploy_to":"","deploy_task":"","commit":"e1b65659e0e656f641736188e7cfa5c40ae4b8e5","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":5},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/source_bundle.go","internal/localci/source_bundle_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/publish/publish.go","internal/publish/publish_test.go","internal/publish/source_bundle_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":106,"number":3,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789432944,"updated":1789435481,"started":0,"finished":1789435481,"deploy_to":"","deploy_task":"","commit":"e47098c30d6ae7b3b9ba4b301203bcd2989f4fa5","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":4},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativeci/publication_retirement.go","internal/nativeci/publication_retirement_test.go","internal/nativecontroller/README.md","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":101,"number":2,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789428583,"updated":1789432945,"started":0,"finished":1789432945,"deploy_to":"","deploy_task":"","commit":"f5bcc247afae03103eaf53c63976dc9177da13b3","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":3},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/nativecontroller/README.md","internal/nativecontroller/controller.go","internal/nativecontroller/controller_test.go","internal/nativecontroller/login_cleanup.go","internal/nativecontroller/login_cleanup_test.go","internal/nativecontroller/runner.go","internal/nativecontroller/runner_test.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""},{"id":98,"number":1,"author":"profrod-principal","parent":0,"event":"pull_request","event_reason":[""],"status":"canceled","errors":null,"created":1789426747,"updated":1789428585,"started":0,"finished":1789428585,"deploy_to":"","deploy_task":"","commit":"060cd80010031abec82396d89043c48fe32768f7","branch":"main","rerun_count":0,"ref":"refs/pull/124/merge","refspec":"master/runtime-woodpecker-20260914:main","author_avatar":"https://avatars.githubusercontent.com/u/325801611?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/pull/124","reviewed_by":"","reviewed":0,"cancel_info":{"superseded_by":2},"changed_files":[".release/ci-external-storage-admission.md",".release/managed-console-retirement.md",".release/native-ci-publication.md",".release/server-ci-lifecycle.md",".release/woodpecker-server-observation.md",".release/worker-restart-admission.md",".woodpecker/runtime-go-v1.yml","cmd/zeo/ci.go","cmd/zeo/ci_local.go","cmd/zeo/ci_native.go","cmd/zeo/ci_server.go","cmd/zeo/ci_worker.go","internal/delivery/local_ci.go","internal/delivery/receipt_candidate.go","internal/delivery/receipt_candidate_test.go","internal/delivery/server_ci_test.go","internal/delivery/server_lifecycle.go","internal/delivery/server_pending.go","internal/delivery/server_pending_test.go","internal/delivery/server_source.go","internal/delivery/server_source_test.go","internal/delivery/server_trigger.go","internal/localci/external_storage.go","internal/localci/external_storage_test.go","internal/localci/model.go","internal/localci/publication_lock.go","internal/localci/publication_lock_test.go","internal/localci/runner.go","internal/localci/server_inventory.go","internal/localci/server_observer.go","internal/localci/server_observer_test.go","internal/localci/server_policy.go","internal/localci/server_policy_test.go","internal/localci/server_range_test.go","internal/localci/server_trigger_guard.go","internal/localci/server_trigger_guard_test.go","internal/localci/worker_admission.go","internal/localci/worker_admission_host.go","internal/localci/worker_admission_host_test.go","internal/localci/worker_admission_test.go","internal/localci/worker_firewall.go","internal/localci/worker_firewall_test.go","internal/localci/worker_shutdown_test.go","internal/localci/worker_socket.go","internal/localci/worker_socket_test.go","internal/nativeci/delivery_adapter.go","internal/relay/authority.go","internal/relay/console_retirement_test.go","internal/service/local_ci.go"],"version":"3.18.1","title":"Qualify CI through standing Go lifecycle and worker recovery","message":"Qualify CI through standing Go lifecycle and worker recovery","timestamp":0,"sender":"profrod-principal","author_email":""}]
```

## Evidence 28: readiness-2367832008/readiness-07.json

SHA256 `c65b3150489cd97b09a8d369ba6f095e9a7d5a7abb85259bcaa5b1c92b0fd6e0`

```text
0001: {
0002:   "agent_id": 4,
0003:   "evidence_directory": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-2367832008",
0004:   "evidence_sha256": {
0005:     "agent4.json": "481a7f18c173d5cf4ceffc95ef860877ad0630f1295a1b76c79a608f7a853882",
0006:     "capacity.json": "94cb95dc2b32db3316b814d46d4dad95426dbd57df8c7903d1db8939db10684b",
0007:     "gate-logs.json": "0f321c26f4a5d0c045c40c633b9aba15c7609b5890175b548445ed91409196ec",
0008:     "guest-runtime.txt": "23f72aca3ff47568dcea7d8297e4075b1d3f7733f7f363f647dcabc016af67ee",
0009:     "launchd.txt": "cd73ab359b235f09f9d7af80caaa179a1375d004c9cfccd6dd4c23405b5275ed",
0010:     "observation0.json": "09a6a59d72852bf349ac7682de81986a86c2941047f2f8bd48090ed9ed38a941",
0011:     "observation1.json": "5a9ff3998c2d8e001186b12c2ee262d117cdbc2e6f22364ef2782f50634e962b",
0012:     "owner.json": "7cccfe88ceea328b5b7a9064057be23dd174239dcdc72b27ad3084d327cb76f0",
0013:     "pipeline-list.json": "7813fd3d20f74eafb149cfc5e06a79ac6e6bde13809c0505d2ee5a8e30501e62",
0014:     "selected-pipeline.json": "12aa133725d46c1ca63733fbc0a67fd6e1e0681cc112d5e1838e5664e34c4533"
0015:   },
0016:   "gate_step_id": 481,
0017:   "observed_at": "2026-09-20T19:36:10.557435Z",
0018:   "pipeline_id": 383,
0019:   "pipeline_number": 47,
0020:   "pool": "zeo-org-20260920",
0021:   "real_pipeline_observed": true,
0022:   "repository_id": 2,
0023:   "worker_policy_id": "org-runtime-worker-20260920-v3",
0024:   "worker_state": "ENABLED",
0025:   "workflow_id": 118
0026: }
```

## Evidence 29: readiness-2367832008/selected-pipeline.json

SHA256 `12aa133725d46c1ca63733fbc0a67fd6e1e0681cc112d5e1838e5664e34c4533`

```text
0001: {"id":383,"number":47,"author":"rodriveracom","parent":0,"event":"push","event_reason":null,"status":"running","errors":null,"created":1789913813,"updated":1789932877,"started":1789932877,"finished":0,"deploy_to":"","deploy_task":"","commit":"6f26535b63460b25665f5b4ea17f1dcd72e05b35","branch":"main","rerun_count":0,"ref":"refs/heads/main","refspec":"","author_avatar":"https://avatars.githubusercontent.com/u/101320?v=4","forge_url":"https://github.com/rodriveracom/zero-employee/commit/6f26535b63460b25665f5b4ea17f1dcd72e05b35","reviewed_by":"","reviewed":0,"workflows":[{"id":118,"pipeline_id":383,"pid":1,"name":"runtime-go-v1","state":"running","started":1789932877,"agent_id":4,"children":[{"id":480,"uuid":"01M2ZJTN8KR3HS6N6N93T5NBQ4","pipeline_id":383,"pid":2,"ppid":1,"name":"git","state":"success","exit_code":0,"started":1789932878,"finished":1789932882,"type":"clone"},{"id":481,"uuid":"01M2ZJTN8MMM2CSNX05EQFYVM3","pipeline_id":383,"pid":3,"ppid":1,"name":"runtime-full-go-gate","state":"running","exit_code":0,"started":1789932882,"type":"commands"}]}],"changed_files":[".release/org-pool-r9-20260920.md",".woodpecker/runtime-go-v1.yml","internal/localci/external_storage.go","internal/localci/worker_admission_host.go","internal/localci/worker_control_root_test.go","internal/localci/worker_live_preconditions_test.go"],"version":"3.18.1","title":"","message":"Merge pull request #137 from rodriveracom/principal/org-pool-r9-20260920\n\nAdmit fresh worker venues with isolated pool and pinned control transport","timestamp":0,"sender":"rodriveracom","author_email":"rorcde+github@gmail.com"}
```

## Evidence 30: preflight-1443410572/bootstrap.txt

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
0001: 
```

## Evidence 31: preflight-1443410572/clock.txt

SHA256 `6d9e317c3fe3291eef8adc477691ac70421265ca019c9ab1a5af8805865f6229`

```text
0001: Clock-setting capability remains absent from lima-guestagent
0002:        Server: 91.189.91.157 (ntp.ubuntu.com)
0003: Poll interval: 34min 8s (min: 32s; max 34min 8s)
0004:          Leap: normal
0005:       Version: 4
0006:       Stratum: 2
0007:     Reference: 84A36001
0008:     Precision: 1us (-24)
0009: Root distance: 22.101ms (max: 5s)
0010:        Offset: +4.510ms
0011:         Delay: 87.057ms
0012:        Jitter: 96.814ms
0013:  Packet count: 10
0014:     Frequency: -2.536ppm
```

## Evidence 32: preflight-1443410572/guest-quiescence.txt

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
0001: 
```

## Evidence 33: preflight-1443410572/image.json

SHA256 `5854aa4c1e805deddd8bcb2228cadbaa03a6969bbc7cce115fc75a863e2076be`

```text
0001: [
0002:     {
0003:         "Id": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
0004:         "RepoTags": [],
0005:         "RepoDigests": [],
0006:         "Comment": "buildkit.dockerfile.v0",
0007:         "Created": "2026-09-14T15:12:13.143088081+01:00",
0008:         "Config": {
0009:             "User": "0:0",
0010:             "Env": [
0011:                 "PATH=/go/bin:/usr/local/go/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
0012:                 "GOLANG_VERSION=1.27.0",
0013:                 "GOTOOLCHAIN=local",
0014:                 "GOPATH=/go",
0015:                 "HOME=/opt/zeo-home",
0016:                 "GOCACHE=/opt/zeo-home/cache",
0017:                 "GOMODCACHE=/opt/zeo-home/mod",
0018:                 "ZEO=/opt/zeo-tools/zeo",
0019:                 "ZEO_RUNTIME_SOURCE=/opt/zeo-runtime"
0020:             ],
0021:             "Cmd": [
0022:                 "bash"
0023:             ],
0024:             "WorkingDir": "/woodpecker/src"
0025:         },
0026:         "Architecture": "arm64",
0027:         "Os": "linux",
0028:         "Size": 770484828,
0029:         "RootFS": {
0030:             "Type": "layers",
0031:             "Layers": [
0032:                 "sha256:ded5352e1593266510db9635d858232746801f4579439d3b7f9ae8da2b2bcd25",
0033:                 "sha256:9d897f560191c6878a8f8478cf0712796beaa6960f1d5fd63765c64d877496f7",
0034:                 "sha256:8b3ebe83732d60708c6694818d8456597ccb651bb94af1a7a5201b27e1b8d6a0",
0035:                 "sha256:57f82a12028428c3d52b7fb556433ddba62d809c24b18e3b8dfb322ea2d23d2d",
0036:                 "sha256:0ae06d04d543a33390ec8f5f261bf3c84d22472593e3e31097f97479a1ac9549",
0037:                 "sha256:1c71a8800a8d4b8a6d9b052ba08800e138ea7193a0a510fa3e22b8be0e9d0679",
0038:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
0039:                 "sha256:d814ee1a967f8b93c78f967a8914df99a01ecfc817b533dcecd42c0f9e40e149",
0040:                 "sha256:9ba264661f7b533bb8e0245eb01d9ed9ff59dfe4c9194027963c1ec9525e246f",
0041:                 "sha256:4e07d95255143a462da2babb4d76dca11f4718ae630ef71198fb24111eb454bb",
0042:                 "sha256:2210f8ef650b84bef67169251caedc5fab9aaa252c3b988faac39f00719b4597",
0043:                 "sha256:ed46a4b35349e51d9a4ada3b1a089094af397672773e6f9cc0cf4b16d0008107",
0044:                 "sha256:dd4933518d4c165a3b7f602f0019edeeff2ba7f3e09ba9f46810cfd04b5e3b0e",
0045:                 "sha256:bbaa325cb5a979ad10460b07ee32500ea19e72b1c1884ed70ed3389bdba10178",
0046:                 "sha256:8242d7339ea9f8acfcb7675d03166ca82bd328bbddb1dbae85a431f7a39dea3a",
0047:                 "sha256:8da890b67eeb2ccaa628a0c8cb05ca6608cda12aa56306593367698516143a5b",
0048:                 "sha256:200b194b675f18eaf20370ac56c3dc7ff4d493941b516df64d5bdc159d2a9639",
0049:                 "sha256:5c60b88654788468a0526b6b08f90c34f3924c07b98d518a4846c5cbb7f09f9f",
0050:                 "sha256:c7d1ab822b61ac1eb8235ea7898687016e15b63a9f1de3619aea261e45b47f17",
0051:                 "sha256:300dd7069ae6072cc33d10b0c49e2ffb2cb569c487975e934ff5eb0897b5907d",
0052:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
0053:                 "sha256:1d23c90f2893f2b95b76c5522437ed23a7d6c8aa5f00b75678e653866089f6c6",
0054:                 "sha256:e846b52e4ed2226f65687713b8d1fdfdd489bd291c000fcb03f4785ca9ec5147",
0055:                 "sha256:14c8b88a1cb4d96a35324fa4dd3d6b84135ea96dbfba92006015e3225ee2d437",
0056:                 "sha256:293dc2b115514e243582d5726dec1e52f933404094a9e19c8b2638ef996692d3",
0057:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
0058:                 "sha256:f70b263e08781fba9f91b0c7ec8bfe3a6d6b5715a14547c7d6b76c1dda34a723",
0059:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef"
0060:             ]
0061:         },
0062:         "Metadata": {
0063:             "LastTagTime": "2026-09-20T15:29:21.516129092Z"
0064:         },
0065:         "Descriptor": {
0066:             "mediaType": "application/vnd.oci.image.index.v1+json",
0067:             "digest": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
0068:             "size": 856
0069:         }
0070:     }
0071: ]
```

## Evidence 34: preflight-1443410572/launchd-readback.txt

SHA256 `8af56e7588c6bcee29a9b2df4c2717841d587f735b5f2a1e9f8d489765224371`

```text
0001: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v3 = {
0002: 	active count = 1
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/worker.plist
0004: 	type = LaunchAgent
0005: 	state = xpcproxy
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		worker
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
0015: 		--plan
0016: 		org-runtime-worker-20260920-v3
0017: 		--resting-exit
0018: 	}
0019: 
0020: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
0021: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
0022: 	inherited environment = {
0023: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0024: 	}
0025: 
0026: 	default environment = {
0027: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0028: 	}
0029: 
0030: 	environment = {
0031: 		OSLogRateLimit => 64
0032: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0033: 		LC_ALL => C
0034: 		HOME => /Users/rodbot
0035: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920.v3
0036: 	}
0037: 
0038: 	domain = gui/501 [100037]
0039: 	asid = 100037
0040: 	minimum runtime = 10
0041: 	exit timeout = 40
0042: 	runs = 1
0043: 	pid = 77514
0044: 	immediate reason = speculative
0045: 	forks = 0
0046: 	execs = 0
0047: 	initialized = 0
0048: 	trampolined = 0
0049: 	started suspended = 0
0050: 	proxy started suspended = 0
0051: 	checked allocations = 0 (queried = 0)
0052: 	checked allocations reason = no host
0053: 	checked allocations flags = 0x0
0054: 	last exit code = (never exited)
0055: 
0056: 	semaphores = {
0057: 		successful exit => 0
0058: 	}
0059: 
0060: 	resource coalition = {
0061: 		ID = 283964
0062: 		type = resource
0063: 		state = active
0064: 		active count = 1
0065: 		name = org.zeroemployee.zeo.ci.worker.org.20260920.v3
0066: 	}
0067: 
0068: 	jetsam coalition = {
0069: 		ID = 283965
0070: 		type = jetsam
0071: 		state = active
0072: 		active count = 1
0073: 		name = org.zeroemployee.zeo.ci.worker.org.20260920.v3
0074: 	}
0075: 
0076: 	spawn type = background (5)
0077: 	jetsam priority = 40
0078: 	jetsam memory limit (active) = (unlimited)
0079: 	jetsam memory limit (inactive) = (unlimited)
0080: 	jetsamproperties category = daemon
0081: 	jetsam thread limit = 32
0082: 	cpumon = default
0083: 
0084: 	properties = runatload | low priority i/o | inferred program
0085: }
```

## Evidence 35: preflight-1443410572/ports.txt

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
0001: 
```

## Evidence 36: preflight-1443410572/v2-label.txt

SHA256 `81e01d8c7f08c93fe7211c9a499310ba3f83d4ceee74453e3eff894d89376dcb`

```text
0001: gui/501/org.zeroemployee.zeo.ci.worker.org.20260920.v2 = {
0002: 	active count = 0
0003: 	path = /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker-port-correction-v1/immutable-policy-reconciliation/worker-v2.plist
0004: 	type = LaunchAgent
0005: 	state = not running
0006: 
0007: 	program = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0008: 	arguments = {
0009: 		/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64
0010: 		ci
0011: 		worker
0012: 		serve
0013: 		--runtime-root
0014: 		/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920
0015: 		--plan
0016: 		org-runtime-worker-20260920-v2
0017: 		--resting-exit
0018: 	}
0019: 
0020: 	stdout path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout
0021: 	stderr path = /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr
0022: 	inherited environment = {
0023: 		SSH_AUTH_SOCK => /var/run/com.apple.launchd.5C0gZxZZYQ/Listeners
0024: 	}
0025: 
0026: 	default environment = {
0027: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0028: 	}
0029: 
0030: 	environment = {
0031: 		OSLogRateLimit => 64
0032: 		PATH => /usr/bin:/bin:/usr/sbin:/sbin
0033: 		LC_ALL => C
0034: 		HOME => /Users/rodbot
0035: 		XPC_SERVICE_NAME => org.zeroemployee.zeo.ci.worker.org.20260920.v2
0036: 	}
0037: 
0038: 	domain = gui/501 [100037]
0039: 	asid = 100037
0040: 	minimum runtime = 10
0041: 	exit timeout = 40
0042: 	runs = 1
0043: 	last exit code = 0
0044: 
0045: 	semaphores = {
0046: 		successful exit => 0
0047: 	}
0048: 
0049: 	resource coalition = {
0050: 		ID = 275897
0051: 		type = resource
0052: 		state = active
0053: 		active count = 1
0054: 		name = org.zeroemployee.zeo.ci.worker.org.20260920.v2
0055: 	}
0056: 
0057: 	jetsam coalition = {
0058: 		ID = 275898
0059: 		type = jetsam
0060: 		state = active
0061: 		active count = 1
0062: 		name = org.zeroemployee.zeo.ci.worker.org.20260920.v2
0063: 	}
0064: 
0065: 	spawn type = background (5)
0066: 	jetsam priority = 40
0067: 	jetsam memory limit (active) = (unlimited)
0068: 	jetsam memory limit (inactive) = (unlimited)
0069: 	jetsamproperties category = daemon
0070: 	jetsam thread limit = 32
0071: 	cpumon = default
0072: 
0073: 	properties = runatload | low priority i/o | inferred program
0074: }
```

## Evidence 37: preflight-1443410572/v3-label-before.txt

SHA256 `9420073f85ea3a3dd686a1d80892213a8b45dd28c5c66f88ccc9c59201c4e550`

```text
0001: Bad request.
0002: Could not find service "org.zeroemployee.zeo.ci.worker.org.20260920.v3" in domain for user gui: 501
```

## Evidence 38: preflight-1443410572/volume-uuid.txt

SHA256 `17af33c71bbdbf2ed211d6637c5e1ab7b5514c8b8bf40f67167c7c655c6ab89d`

```text
0001: 283DC34E-1271-47EF-A696-21AB1555BE35
```

## Evidence 39: preflight-1443410572/volume.plist

SHA256 `a1f71547a15241fee40b2aeef75183e08ee22be418ef0768a4410bc248ce4c3b`

```text
0001: <?xml version="1.0" encoding="UTF-8"?>
0002: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
0003: <plist version="1.0">
0004: <dict>
0005: 	<key>APFSContainerFree</key>
0006: 	<integer>199115493376</integer>
0007: 	<key>APFSContainerReference</key>
0008: 	<string>disk12</string>
0009: 	<key>APFSContainerSize</key>
0010: 	<integer>206158430208</integer>
0011: 	<key>APFSPhysicalStores</key>
0012: 	<array>
0013: 		<dict>
0014: 			<key>APFSPhysicalStore</key>
0015: 			<string>disk11s2</string>
0016: 		</dict>
0017: 	</array>
0018: 	<key>APFSSnapshot</key>
0019: 	<false/>
0020: 	<key>Bootable</key>
0021: 	<true/>
0022: 	<key>BusProtocol</key>
0023: 	<string>Disk Image</string>
0024: 	<key>CanBeMadeBootable</key>
0025: 	<false/>
0026: 	<key>CanBeMadeBootableRequiresDestroy</key>
0027: 	<false/>
0028: 	<key>CapacityInUse</key>
0029: 	<integer>6909296640</integer>
0030: 	<key>Content</key>
0031: 	<string>41504653-0000-11AA-AA11-00306543ECAC</string>
0032: 	<key>DeviceBlockSize</key>
0033: 	<integer>4096</integer>
0034: 	<key>DeviceIdentifier</key>
0035: 	<string>disk12s1</string>
0036: 	<key>DeviceNode</key>
0037: 	<string>/dev/disk12s1</string>
0038: 	<key>DeviceTreePath</key>
0039: 	<string>IODeviceTree:/</string>
0040: 	<key>DiskUUID</key>
0041: 	<string>283DC34E-1271-47EF-A696-21AB1555BE35</string>
0042: 	<key>Ejectable</key>
0043: 	<true/>
0044: 	<key>EjectableMediaAutomaticUnderSoftwareControl</key>
0045: 	<true/>
0046: 	<key>EjectableOnly</key>
0047: 	<true/>
0048: 	<key>Encryption</key>
0049: 	<false/>
0050: 	<key>EncryptionThisVolumeProper</key>
0051: 	<false/>
0052: 	<key>FileVault</key>
0053: 	<false/>
0054: 	<key>FilesystemName</key>
0055: 	<string>APFS</string>
0056: 	<key>FilesystemType</key>
0057: 	<string>apfs</string>
0058: 	<key>FilesystemUserVisibleName</key>
0059: 	<string>APFS</string>
0060: 	<key>FreeSpace</key>
0061: 	<integer>0</integer>
0062: 	<key>GlobalPermissionsEnabled</key>
0063: 	<false/>
0064: 	<key>IOKitSize</key>
0065: 	<integer>206158430208</integer>
0066: 	<key>IORegistryEntryName</key>
0067: 	<string>ZeoOrg20260920</string>
0068: 	<key>Internal</key>
0069: 	<false/>
0070: 	<key>Locked</key>
0071: 	<false/>
0072: 	<key>MediaName</key>
0073: 	<string></string>
0074: 	<key>MediaType</key>
0075: 	<string>Generic</string>
0076: 	<key>MountPoint</key>
0077: 	<string>/Volumes/ZeoOrg20260920</string>
0078: 	<key>OSInternalMedia</key>
0079: 	<false/>
0080: 	<key>ParentWholeDisk</key>
0081: 	<string>disk12</string>
0082: 	<key>PartitionMapPartition</key>
0083: 	<false/>
0084: 	<key>RAIDMaster</key>
0085: 	<false/>
0086: 	<key>RAIDSlice</key>
0087: 	<false/>
0088: 	<key>Removable</key>
0089: 	<true/>
0090: 	<key>RemovableMedia</key>
0091: 	<true/>
0092: 	<key>RemovableMediaOrExternalDevice</key>
0093: 	<true/>
0094: 	<key>SMARTDeviceSpecificKeysMayVaryNotGuaranteed</key>
0095: 	<dict/>
0096: 	<key>SMARTStatus</key>
0097: 	<string>Not Supported</string>
0098: 	<key>Sealed</key>
0099: 	<string>No</string>
0100: 	<key>Size</key>
0101: 	<integer>206158430208</integer>
0102: 	<key>SupportsGlobalPermissionsDisable</key>
0103: 	<true/>
0104: 	<key>SystemImage</key>
0105: 	<false/>
0106: 	<key>TotalSize</key>
0107: 	<integer>206158430208</integer>
0108: 	<key>VolumeAllocationBlockSize</key>
0109: 	<integer>4096</integer>
0110: 	<key>VolumeName</key>
0111: 	<string>ZeoOrg20260920</string>
0112: 	<key>VolumeSize</key>
0113: 	<integer>0</integer>
0114: 	<key>VolumeUUID</key>
0115: 	<string>283DC34E-1271-47EF-A696-21AB1555BE35</string>
0116: 	<key>WholeDisk</key>
0117: 	<false/>
0118: 	<key>Writable</key>
0119: 	<true/>
0120: 	<key>WritableMedia</key>
0121: 	<true/>
0122: 	<key>WritableVolume</key>
0123: 	<true/>
0124: </dict>
0125: </plist>
```

## Evidence 40: controller-preflight-990490692/binding-verified.txt

SHA256 `705dbb4faa1cb01edd7925e26e3105bac4b6cd67115dbd79af469ef68d379ea2`

```text
0001: publisher and lifecycle match 645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603
```

## Evidence 41: controller-preflight-990490692/clock.txt

SHA256 `6d9e317c3fe3291eef8adc477691ac70421265ca019c9ab1a5af8805865f6229`

```text
0001: Clock-setting capability remains absent from lima-guestagent
0002:        Server: 91.189.91.157 (ntp.ubuntu.com)
0003: Poll interval: 34min 8s (min: 32s; max 34min 8s)
0004:          Leap: normal
0005:       Version: 4
0006:       Stratum: 2
0007:     Reference: 84A36001
0008:     Precision: 1us (-24)
0009: Root distance: 22.101ms (max: 5s)
0010:        Offset: +4.510ms
0011:         Delay: 87.057ms
0012:        Jitter: 96.814ms
0013:  Packet count: 10
0014:     Frequency: -2.536ppm
```

## Evidence 42: controller-preflight-990490692/controller-before.txt

SHA256 `2cfb4afd3f2135cf7a506dd827495334f472be0f65ac6bb3172b6d08e0abafda`

```text
0001: Bad request.
0002: Could not find service "org.zeroemployee.zeo.ci.controller.org.20260920" in domain for user gui: 501
```

## Evidence 43: controller-preflight-990490692/fresh-readiness.txt

SHA256 `2f437343ced530868fea5e5dde5481f68061cdba5f9f5ac76ad08798039b7605`

```text
0001: READINESS-07 PASSED pipeline 47 workflow 118 Evidence /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/readiness-1564130902
```

## Evidence 44: controller-preflight-990490692/image.json

SHA256 `5854aa4c1e805deddd8bcb2228cadbaa03a6969bbc7cce115fc75a863e2076be`

```text
0001: [
0002:     {
0003:         "Id": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
0004:         "RepoTags": [],
0005:         "RepoDigests": [],
0006:         "Comment": "buildkit.dockerfile.v0",
0007:         "Created": "2026-09-14T15:12:13.143088081+01:00",
0008:         "Config": {
0009:             "User": "0:0",
0010:             "Env": [
0011:                 "PATH=/go/bin:/usr/local/go/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
0012:                 "GOLANG_VERSION=1.27.0",
0013:                 "GOTOOLCHAIN=local",
0014:                 "GOPATH=/go",
0015:                 "HOME=/opt/zeo-home",
0016:                 "GOCACHE=/opt/zeo-home/cache",
0017:                 "GOMODCACHE=/opt/zeo-home/mod",
0018:                 "ZEO=/opt/zeo-tools/zeo",
0019:                 "ZEO_RUNTIME_SOURCE=/opt/zeo-runtime"
0020:             ],
0021:             "Cmd": [
0022:                 "bash"
0023:             ],
0024:             "WorkingDir": "/woodpecker/src"
0025:         },
0026:         "Architecture": "arm64",
0027:         "Os": "linux",
0028:         "Size": 770484828,
0029:         "RootFS": {
0030:             "Type": "layers",
0031:             "Layers": [
0032:                 "sha256:ded5352e1593266510db9635d858232746801f4579439d3b7f9ae8da2b2bcd25",
0033:                 "sha256:9d897f560191c6878a8f8478cf0712796beaa6960f1d5fd63765c64d877496f7",
0034:                 "sha256:8b3ebe83732d60708c6694818d8456597ccb651bb94af1a7a5201b27e1b8d6a0",
0035:                 "sha256:57f82a12028428c3d52b7fb556433ddba62d809c24b18e3b8dfb322ea2d23d2d",
0036:                 "sha256:0ae06d04d543a33390ec8f5f261bf3c84d22472593e3e31097f97479a1ac9549",
0037:                 "sha256:1c71a8800a8d4b8a6d9b052ba08800e138ea7193a0a510fa3e22b8be0e9d0679",
0038:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
0039:                 "sha256:d814ee1a967f8b93c78f967a8914df99a01ecfc817b533dcecd42c0f9e40e149",
0040:                 "sha256:9ba264661f7b533bb8e0245eb01d9ed9ff59dfe4c9194027963c1ec9525e246f",
0041:                 "sha256:4e07d95255143a462da2babb4d76dca11f4718ae630ef71198fb24111eb454bb",
0042:                 "sha256:2210f8ef650b84bef67169251caedc5fab9aaa252c3b988faac39f00719b4597",
0043:                 "sha256:ed46a4b35349e51d9a4ada3b1a089094af397672773e6f9cc0cf4b16d0008107",
0044:                 "sha256:dd4933518d4c165a3b7f602f0019edeeff2ba7f3e09ba9f46810cfd04b5e3b0e",
0045:                 "sha256:bbaa325cb5a979ad10460b07ee32500ea19e72b1c1884ed70ed3389bdba10178",
0046:                 "sha256:8242d7339ea9f8acfcb7675d03166ca82bd328bbddb1dbae85a431f7a39dea3a",
0047:                 "sha256:8da890b67eeb2ccaa628a0c8cb05ca6608cda12aa56306593367698516143a5b",
0048:                 "sha256:200b194b675f18eaf20370ac56c3dc7ff4d493941b516df64d5bdc159d2a9639",
0049:                 "sha256:5c60b88654788468a0526b6b08f90c34f3924c07b98d518a4846c5cbb7f09f9f",
0050:                 "sha256:c7d1ab822b61ac1eb8235ea7898687016e15b63a9f1de3619aea261e45b47f17",
0051:                 "sha256:300dd7069ae6072cc33d10b0c49e2ffb2cb569c487975e934ff5eb0897b5907d",
0052:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
0053:                 "sha256:1d23c90f2893f2b95b76c5522437ed23a7d6c8aa5f00b75678e653866089f6c6",
0054:                 "sha256:e846b52e4ed2226f65687713b8d1fdfdd489bd291c000fcb03f4785ca9ec5147",
0055:                 "sha256:14c8b88a1cb4d96a35324fa4dd3d6b84135ea96dbfba92006015e3225ee2d437",
0056:                 "sha256:293dc2b115514e243582d5726dec1e52f933404094a9e19c8b2638ef996692d3",
0057:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef",
0058:                 "sha256:f70b263e08781fba9f91b0c7ec8bfe3a6d6b5715a14547c7d6b76c1dda34a723",
0059:                 "sha256:5f70bf18a086007016e948b04aed3b82103a36bea41755b6cddfaf10ace3c6ef"
0060:             ]
0061:         },
0062:         "Metadata": {
0063:             "LastTagTime": "2026-09-20T15:29:21.516129092Z"
0064:         },
0065:         "Descriptor": {
0066:             "mediaType": "application/vnd.oci.image.index.v1+json",
0067:             "digest": "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562",
0068:             "size": 856
0069:         }
0070:     }
0071: ]
```

## Evidence 45: controller-preflight-990490692/uuid.txt

SHA256 `17af33c71bbdbf2ed211d6637c5e1ab7b5514c8b8bf40f67167c7c655c6ab89d`

```text
0001: 283DC34E-1271-47EF-A696-21AB1555BE35
```

## Evidence 46: controller-preflight-990490692/volume.plist

SHA256 `488c9cd320745fa775c0a19c833b580345f1c3efa1e65746e6d4fac9fd7814cb`

```text
0001: <?xml version="1.0" encoding="UTF-8"?>
0002: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
0003: <plist version="1.0">
0004: <dict>
0005: 	<key>APFSContainerFree</key>
0006: 	<integer>197383557120</integer>
0007: 	<key>APFSContainerReference</key>
0008: 	<string>disk12</string>
0009: 	<key>APFSContainerSize</key>
0010: 	<integer>206158430208</integer>
0011: 	<key>APFSPhysicalStores</key>
0012: 	<array>
0013: 		<dict>
0014: 			<key>APFSPhysicalStore</key>
0015: 			<string>disk11s2</string>
0016: 		</dict>
0017: 	</array>
0018: 	<key>APFSSnapshot</key>
0019: 	<false/>
0020: 	<key>Bootable</key>
0021: 	<true/>
0022: 	<key>BusProtocol</key>
0023: 	<string>Disk Image</string>
0024: 	<key>CanBeMadeBootable</key>
0025: 	<false/>
0026: 	<key>CanBeMadeBootableRequiresDestroy</key>
0027: 	<false/>
0028: 	<key>CapacityInUse</key>
0029: 	<integer>8641228800</integer>
0030: 	<key>Content</key>
0031: 	<string>41504653-0000-11AA-AA11-00306543ECAC</string>
0032: 	<key>DeviceBlockSize</key>
0033: 	<integer>4096</integer>
0034: 	<key>DeviceIdentifier</key>
0035: 	<string>disk12s1</string>
0036: 	<key>DeviceNode</key>
0037: 	<string>/dev/disk12s1</string>
0038: 	<key>DeviceTreePath</key>
0039: 	<string>IODeviceTree:/</string>
0040: 	<key>DiskUUID</key>
0041: 	<string>283DC34E-1271-47EF-A696-21AB1555BE35</string>
0042: 	<key>Ejectable</key>
0043: 	<true/>
0044: 	<key>EjectableMediaAutomaticUnderSoftwareControl</key>
0045: 	<true/>
0046: 	<key>EjectableOnly</key>
0047: 	<true/>
0048: 	<key>Encryption</key>
0049: 	<false/>
0050: 	<key>EncryptionThisVolumeProper</key>
0051: 	<false/>
0052: 	<key>FileVault</key>
0053: 	<false/>
0054: 	<key>FilesystemName</key>
0055: 	<string>APFS</string>
0056: 	<key>FilesystemType</key>
0057: 	<string>apfs</string>
0058: 	<key>FilesystemUserVisibleName</key>
0059: 	<string>APFS</string>
0060: 	<key>FreeSpace</key>
0061: 	<integer>0</integer>
0062: 	<key>GlobalPermissionsEnabled</key>
0063: 	<false/>
0064: 	<key>IOKitSize</key>
0065: 	<integer>206158430208</integer>
0066: 	<key>IORegistryEntryName</key>
0067: 	<string>ZeoOrg20260920</string>
0068: 	<key>Internal</key>
0069: 	<false/>
0070: 	<key>Locked</key>
0071: 	<false/>
0072: 	<key>MediaName</key>
0073: 	<string></string>
0074: 	<key>MediaType</key>
0075: 	<string>Generic</string>
0076: 	<key>MountPoint</key>
0077: 	<string>/Volumes/ZeoOrg20260920</string>
0078: 	<key>OSInternalMedia</key>
0079: 	<false/>
0080: 	<key>ParentWholeDisk</key>
0081: 	<string>disk12</string>
0082: 	<key>PartitionMapPartition</key>
0083: 	<false/>
0084: 	<key>RAIDMaster</key>
0085: 	<false/>
0086: 	<key>RAIDSlice</key>
0087: 	<false/>
0088: 	<key>Removable</key>
0089: 	<true/>
0090: 	<key>RemovableMedia</key>
0091: 	<true/>
0092: 	<key>RemovableMediaOrExternalDevice</key>
0093: 	<true/>
0094: 	<key>SMARTDeviceSpecificKeysMayVaryNotGuaranteed</key>
0095: 	<dict/>
0096: 	<key>SMARTStatus</key>
0097: 	<string>Not Supported</string>
0098: 	<key>Sealed</key>
0099: 	<string>No</string>
0100: 	<key>Size</key>
0101: 	<integer>206158430208</integer>
0102: 	<key>SupportsGlobalPermissionsDisable</key>
0103: 	<true/>
0104: 	<key>SystemImage</key>
0105: 	<false/>
0106: 	<key>TotalSize</key>
0107: 	<integer>206158430208</integer>
0108: 	<key>VolumeAllocationBlockSize</key>
0109: 	<integer>4096</integer>
0110: 	<key>VolumeName</key>
0111: 	<string>ZeoOrg20260920</string>
0112: 	<key>VolumeSize</key>
0113: 	<integer>0</integer>
0114: 	<key>VolumeUUID</key>
0115: 	<string>283DC34E-1271-47EF-A696-21AB1555BE35</string>
0116: 	<key>WholeDisk</key>
0117: 	<false/>
0118: 	<key>Writable</key>
0119: 	<true/>
0120: 	<key>WritableMedia</key>
0121: 	<true/>
0122: 	<key>WritableVolume</key>
0123: 	<true/>
0124: </dict>
0125: </plist>
```
