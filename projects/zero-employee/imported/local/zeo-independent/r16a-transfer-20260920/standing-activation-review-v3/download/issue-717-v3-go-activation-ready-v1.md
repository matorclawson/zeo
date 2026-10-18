# Act4 complete; operator Act5 prepared in Go

Authority: corrected runbook5751854796; operator Act3 transcript5751865321.
Act3 independently read back: owner absent, capacity lock retained. Operator timestamp is UNKNOWN; posted GitHub comment timestamp is publication time, not inferred removal time.

V3 installed with qualified binary after offline validation; canonical digest5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4. Only id and known_hosts reference changed from v2. Control known_hosts line copied byte-for-byte; org key matches Act1 proven fingerprint. V2 remains intact.

Port inventory covers both zeo and zeo-independent roots,31 installed policy-shaped records, no read errors. As ruled, zeoapp-worker-20260919-v1 still has49202/49203: N12 latent collision. It is not activated. V2 and v3 describe the same org venue; v2 label remains parked. Read-only activation preflight confirms no live org worker and no listeners on these ports. Inventory was recorded after config-only installation, before activation; no pre-install timing claim.

The Go activation binary accepts --check (read-only preflight) or --activate (operator only). Preflight passed. Its manifest pins source, executable, plist, policy, known_hosts and clock script. Guards check live v3 policy, authority digest/expiry/revocation, qualified binary/Colima, volume UUID, both capacity reserves, clock custody, exact image, absent owner, guest unit stopped/empty containers, no org process, free ports, parked v2 label, absent v3 label. --activate creates one dispatch directory and bootstraps exactly the v3 plist. Failures retain observations; no automatic replay. It prints the plist and stops for independent runtime/provider readback. A PID alone is not readiness.

Operator command, after reviewing the embedded source:

```
/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/activate-reviewed-v3 --activate
```

No activation, new venue, authority change, keychain access, revocation or ruleset mutation was performed during preparation. Next: operator Act5, fresh Act6 readiness, then separate controller act. No historic pipeline45 evidence reused as readiness.

## Evidence 1: PROCEDURE.md

SHA256 `156e7157c5773a8c6446204a0b2fab23a250e3b90f57253af23f367e79c7c568`

```text
0001: # Act4 complete; operator Act5 prepared in Go
0002: 
0003: Authority: corrected runbook5751854796; operator Act3 transcript5751865321.
0004: Act3 independently read back: owner absent, capacity lock retained. Operator timestamp is UNKNOWN; posted GitHub comment timestamp is publication time, not inferred removal time.
0005: 
0006: V3 installed with qualified binary after offline validation; canonical digest5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4. Only id and known_hosts reference changed from v2. Control known_hosts line copied byte-for-byte; org key matches Act1 proven fingerprint. V2 remains intact.
0007: 
0008: Port inventory covers both zeo and zeo-independent roots,31 installed policy-shaped records, no read errors. As ruled, zeoapp-worker-20260919-v1 still has49202/49203: N12 latent collision. It is not activated. V2 and v3 describe the same org venue; v2 label remains parked. Read-only activation preflight confirms no live org worker and no listeners on these ports. Inventory was recorded after config-only installation, before activation; no pre-install timing claim.
0009: 
0010: The Go activation binary accepts --check (read-only preflight) or --activate (operator only). Preflight passed. Its manifest pins source, executable, plist, policy, known_hosts and clock script. Guards check live v3 policy, authority digest/expiry/revocation, qualified binary/Colima, volume UUID, both capacity reserves, clock custody, exact image, absent owner, guest unit stopped/empty containers, no org process, free ports, parked v2 label, absent v3 label. --activate creates one dispatch directory and bootstraps exactly the v3 plist. Failures retain observations; no automatic replay. It prints the plist and stops for independent runtime/provider readback. A PID alone is not readiness.
0011: 
0012: Operator command, after reviewing the embedded source:
0013: 
0014: ```
0015: /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/activate-reviewed-v3 --activate
0016: ```
0017: 
0018: No activation, new venue, authority change, keychain access, revocation or ruleset mutation was performed during preparation. Next: operator Act5, fresh Act6 readiness, then separate controller act. No historic pipeline45 evidence reused as readiness.
```

## Evidence 2: act3-independent-readback.json

SHA256 `d12ed39b5414df2cb8fe4d1703ee4191eb77ac340c7fe3798c42d3bab9c69ee6`

```text
0001: {
0002:   "capacity_lock_present": true,
0003:   "observed_at": "2026-09-20T18:50:00.592305Z",
0004:   "operator_evidence": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5751865321",
0005:   "operator_removal_timestamp": "UNKNOWN; comment timestamp is publication time",
0006:   "owner_absent": true,
0007:   "policy_digest": "74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7",
0008:   "raw_owner_sha_before": "5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6",
0009:   "removed_by": "operator, per posted shell transcript"
0010: }
```

## Evidence 3: activate.go

SHA256 `b058f75f71b6ee0503608803c68e44d6bbc2ff59e8bc4197328ca14c29ffd456`

```text
0001: // Operator Act5. --check runs only preflight; --activate bootstraps once.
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
0018: const previous = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2"
0019: const workerRoot = "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920"
0020: const controllerRoot = "/Users/rodbot/.local/share/zeo/zero-employee-ci-gate-20260919/server-runtime"
0021: const home = "/Volumes/ZeoOrg20260920/runtime-ci/colima"
0022: const colima = "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima"
0023: 
0024: var output string
0025: 
0026: func must(e error) {
0027: 	if e != nil {
0028: 		panic(e)
0029: 	}
0030: }
0031: func require(b bool, s string) {
0032: 	if !b {
0033: 		panic(s)
0034: 	}
0035: }
0036: func read(s string) []byte { b, e := os.ReadFile(s); must(e); return b }
0037: func hash(b []byte) string { return fmt.Sprintf("%x", sha256.Sum256(b)) }
0038: func absent(s string) bool { _, e := os.Lstat(s); return os.IsNotExist(e) }
0039: func run(name string, input []byte, args ...string) ([]byte, error) {
0040: 	c := exec.Command(args[0], args[1:]...)
0041: 	c.Env = append(os.Environ(), "COLIMA_HOME="+home)
0042: 	if input != nil {
0043: 		c.Stdin = bytes.NewReader(input)
0044: 	}
0045: 	b, e := c.CombinedOutput()
0046: 	must(os.WriteFile(filepath.Join(output, name), b, 0600))
0047: 	return b, e
0048: }
0049: func main() {
0050: 	syscall.Umask(0077)
0051: 	require(len(os.Args) == 2 && (os.Args[1] == "--check" || os.Args[1] == "--activate"), "use --check or --activate")
0052: 	var err error
0053: 	output, err = os.MkdirTemp(p, "preflight-")
0054: 	must(err)
0055: 	defer func() {
0056: 		if r := recover(); r != nil {
0057: 			must(os.WriteFile(output+"/STOP.txt", []byte(fmt.Sprint(r)+"\n"), 0600))
0058: 			fmt.Fprintln(os.Stderr, "STOP:", r, "Evidence:", output)
0059: 			os.Exit(1)
0060: 		}
0061: 	}()
0062: 	for _, line := range strings.Split(strings.TrimSpace(string(read(p+"/activation-prepared.sha256"))), "\n") {
0063: 		parts := strings.SplitN(line, "  ", 2)
0064: 		require(len(parts) == 2, "invalid manifest")
0065: 		require(hash(read(parts[1])) == parts[0], "prepared file changed: "+parts[1])
0066: 	}
0067: 	require(hash(read(workerRoot+"/local-ci/workers/org-runtime-worker-20260920-v3/policy.json")) == "5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4", "installed v3 changed")
0068: 	var binding struct {
0069: 		Live    bool   `json:"live_install"`
0070: 		Root    string `json:"root"`
0071: 		Expires string `json:"expires_at"`
0072: 		Digest  string `json:"publisher_digest"`
0073: 	}
0074: 	must(json.Unmarshal(read(previous+"/authority-install-dispatched/binding.json"), &binding))
0075: 	require(binding.Live && binding.Root == controllerRoot, "wrong authority binding")
0076: 	expires, e := time.Parse(time.RFC3339, binding.Expires)
0077: 	must(e)
0078: 	require(time.Now().Before(expires), "authority expired")
0079: 	require(binding.Digest == "645e7bca0adbdf8fa61b4870e6d25cffb44bf6a67b20bff0ec73b61d6f579603", "unexpected publisher digest")
0080: 	require(hash(read(controllerRoot+"/delivery-authority/policies/org-runtime-publisher-20260920-v1.json")) == binding.Digest, "publisher changed")
0081: 	require(absent(controllerRoot+"/delivery-authority/revocations/org-runtime-publisher-20260920-v1.json"), "publisher revoked")
0082: 	require(hash(read("/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64")) == "54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1", "qualified binary changed")
0083: 	require(hash(read(colima)) == "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf", "Colima changed")
0084: 	volume, e := run("volume.plist", nil, "/usr/sbin/diskutil", "info", "-plist", "/Volumes/ZeoOrg20260920")
0085: 	must(e)
0086: 	uuid, e := run("volume-uuid.txt", volume, "/usr/bin/plutil", "-extract", "VolumeUUID", "raw", "-o", "-", "-")
0087: 	must(e)
0088: 	require(strings.TrimSpace(string(uuid)) == "283DC34E-1271-47EF-A696-21AB1555BE35", "wrong volume")
0089: 	for _, r := range []struct {
0090: 		path    string
0091: 		reserve uint64
0092: 	}{{"/Volumes/ZeoOrg20260920", 96 << 30}, {"/Volumes/AIPEMedia1", 160 << 30}} {
0093: 		var s syscall.Statfs_t
0094: 		must(syscall.Statfs(r.path, &s))
0095: 		total := uint64(s.Blocks) * uint64(s.Bsize)
0096: 		free := uint64(s.Bavail) * uint64(s.Bsize)
0097: 		floor := (total + 4) / 5
0098: 		require(free >= floor && free-floor >= r.reserve, "capacity refused: "+r.path)
0099: 	}
0100: 	clock := read("/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-approved-blocks-v3/check-clock-v1.sh")
0101: 	_, e = run("clock.txt", clock, colima, "ssh", "--profile", "wp-linux-org", "--", "sh", "-s")
0102: 	must(e)
0103: 	image, e := run("image.json", nil, colima, "ssh", "--profile", "wp-linux-org", "--", "docker", "image", "inspect", "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562")
0104: 	must(e)
0105: 	var images []struct {
0106: 		ID string `json:"Id"`
0107: 	}
0108: 	must(json.Unmarshal(image, &images))
0109: 	require(len(images) == 1 && images[0].ID == "sha256:195bad14b6a0ebe6b0aa394ae9633639b78a1c911358c649af85fd99e7529562", "wrong image")
0110: 	require(absent(home+"/.zeo-worker-admission-owner.json"), "owner present")
0111: 	_, e = run("guest-quiescence.txt", nil, colima, "ssh", "--profile", "wp-linux-org", "--", "sh", "-c", `set -eu; test "$(systemctl show zeo-woodpecker-agent.service -p MainPID --value)" = 0; test -z "$(docker ps -q)"`)
0112: 	must(e)
0113: 	processes, e := run("process-context.txt", nil, "/bin/ps", "-axo", "pid=,command=")
0114: 	must(e)
0115: 	for _, line := range strings.Split(string(processes), "\n") {
0116: 		require(!(strings.Contains(line, "zeo-darwin-arm64 ci worker") && strings.Contains(line, workerRoot)), "org worker running")
0117: 	}
0118: 	ports, e := run("ports.txt", nil, "/usr/sbin/lsof", "-nP", "-iTCP:49202", "-iTCP:49203", "-sTCP:LISTEN")
0119: 	ex, ok := e.(*exec.ExitError)
0120: 	require(ok && ex.ExitCode() == 1 && len(ports) == 0, "ports occupied or observation unavailable")
0121: 	domain := fmt.Sprintf("gui/%d", os.Getuid())
0122: 	label := "org.zeroemployee.zeo.ci.worker.org.20260920.v3"
0123: 	old, e := run("v2-label.txt", nil, "/bin/launchctl", "print", domain+"/org.zeroemployee.zeo.ci.worker.org.20260920.v2")
0124: 	require(e != nil || bytes.Contains(old, []byte("state = not running")), "v2 is active")
0125: 	_, e = run("v3-label-before.txt", nil, "/bin/launchctl", "print", domain+"/"+label)
0126: 	ex, ok = e.(*exec.ExitError)
0127: 	require(ok && ex.ExitCode() == 113, "v3 already loaded or launchctl unavailable")
0128: 	if os.Args[1] == "--check" {
0129: 		fmt.Println("PREFLIGHT PASSED; no activation. Evidence:", output)
0130: 		return
0131: 	}
0132: 	require(absent(home+"/.zeo-worker-admission-owner.json"), "owner appeared before dispatch")
0133: 	must(os.Mkdir(p+"/worker-activation-dispatched", 0700))
0134: 	_, e = run("bootstrap.txt", nil, "/bin/launchctl", "bootstrap", domain, p+"/worker.plist")
0135: 	must(e)
0136: 	_, e = run("launchd-readback.txt", nil, "/bin/launchctl", "print", domain+"/"+label)
0137: 	must(e)
0138: 	fmt.Println("BOOTSTRAPPED", p+"/worker.plist", "STOP for independent worker/provider readback. Evidence:", output)
0139: }
```

## Evidence 4: activation-prepared.sha256

SHA256 `970ba7791b93b7bc3591891cf4e96129f34366a70b57cc32b874498114313c80`

```text
0001: b058f75f71b6ee0503608803c68e44d6bbc2ff59e8bc4197328ca14c29ffd456  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/activate.go
0002: 6dae6485b2c6e3c92960d223ab40d1c8ec2db091b92ffd1eeb539dbfe5b9be50  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/activate-reviewed-v3
0003: f7f20f9606d6cff82daf516918911687cc5eeffa1f9a8136e412d027bd7a907e  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/worker.plist
0004: 7b41bbe856855b1c7d503129ff55fd92551816177b9a268a3cdfd3cb14fe37b9  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/worker-policy.json
0005: 5d3cbd0deb9b05aab42c65a71171f62d11258c0c311b052350e1f573d5439e39  /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/known_hosts
0006: 5533947b9c5414348f47c1a11fa624ee4a61e601d8b85302779885b68a409a80  /Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-approved-blocks-v3/check-clock-v1.sh
```

## Evidence 5: guest-public-key-readback.txt

SHA256 `180fd88bd483c970399e844f295977e8935e18792bcfb4d94df60a18a7b13954`

```text
0001: 256 SHA256:ANhtEieLFMIhNc8vYt0I7vh4pLLDolwuVX5XrrEKGmU root@colima-wp-linux-org (ED25519)
0002: ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICLErEHIreEqKhfkLzQCNaBHZTG4MUIl7QSRphI7fbBO root@colima-wp-linux-org
```

## Evidence 6: install-readback.json

SHA256 `1c9f26816ee49281dc7a60073c19f565e10ad9939c19e024cc278e859ebb7b10`

```text
0001: {
0002:   "activation_performed": false,
0003:   "known_hosts_sha256": "5d3cbd0deb9b05aab42c65a71171f62d11258c0c311b052350e1f573d5439e39",
0004:   "policy_digest": "5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4",
0005:   "v2_preserved": true
0006: }
```

## Evidence 7: installed-policy.json

SHA256 `5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4`

```text
0001: {"schema":"zeo.worker-admission-policy/v2","id":"org-runtime-worker-20260920-v3","repository":"","repository_id":0,"agent_id":4,"url":"https://mac-mini.tail29b7b0.ts.net:8443","token_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","storage":{"colima_home":"/Volumes/ZeoOrg20260920/runtime-ci/colima","mount_point":"/Volumes/ZeoOrg20260920","volume_uuid":"283DC34E-1271-47EF-A696-21AB1555BE35","reserved_bytes":103079215104,"parent_mount_point":"/Volumes/AIPEMedia1","parent_volume_uuid":"8A5FA18C-96EE-3D0E-85CB-26CEF0389E85","parent_reserved_bytes":171798691840},"ssh":{"path":"/usr/bin/ssh","sha256":"17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"},"ssh_config":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf","sha256":"2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"},"known_hosts":{"path":"/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/known_hosts","sha256":"5d3cbd0deb9b05aab42c65a71171f62d11258c0c311b052350e1f573d5439e39"},"control_ssh_config":{"path":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf","sha256":"f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"},"control_ssh_host":"lima-colima-wp-control","worker_port_file":"/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config","control_port_file":"/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config","control_port_source_root":"/Volumes/ZeoCI20260914/runtime-ci/colima","socket_directory":"/Users/rodbot/.local/share/zeo/org-wps","ssh_host":"lima-colima-wp-linux-org","guest_root":"/home/rodbot.guest/org-worker-20260920","agent_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","environment_sha256":"b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718","service_sha256":"7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4","firewall_sha256":"778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0","firewall":[{"family":"iptables","chain":"ZEO_CI_EGRESS","rules":[["-m","conntrack","--ctstate","RELATED,ESTABLISHED","-j","RETURN"],["-d","192.168.5.3/32","-p","udp","-m","udp","--dport","53","-j","RETURN"],["-d","192.168.5.3/32","-p","tcp","-m","tcp","--dport","53","-j","RETURN"],["-d","0.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","10.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","100.64.0.0/10","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","127.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","169.254.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","172.16.0.0/12","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","192.168.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","224.0.0.0/4","-j","REJECT","--reject-with","icmp-port-unreachable"],["-j","RETURN"]]},{"family":"iptables","chain":"DOCKER-USER","rules":[["-i","br+","-j","ZEO_CI_EGRESS"],["-i","docker0","-j","ZEO_CI_EGRESS"]]},{"family":"iptables","chain":"INPUT","rules":[["-d","192.168.5.3/32","-i","br+","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","br+","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-i","br+","-j","REJECT","--reject-with","icmp-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp-port-unreachable"]]},{"family":"ip6tables","chain":"INPUT","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]},{"family":"ip6tables","chain":"FORWARD","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]}],"labels":"platform=linux/arm64,!pool=zeo-org-20260920,repo=*","memory_bytes":1610612736,"cpu_quota":150000,"proxy_port":49202,"control_port":49203,"control_remote_port":49000,"worker_port":49101,"repositories":[{"repository":"rodriveracom/org-zeroemployeeorg","repository_id":3},{"repository":"rodriveracom/zero-employee","repository_id":2}]}
```

## Evidence 8: inventory.go

SHA256 `bf60be955396d1efd087199cbda10d23091bf6df8555d366f4cf83a5a9eb5678`

```text
0001: package main
0002: import("encoding/json";"fmt";"io/fs";"os";"path/filepath";"strings";"time")
0003: func main(){var rows []map[string]any;var failures []string;roots:=[]string{"/Users/rodbot/.local/share/zeo","/Users/rodbot/.local/share/zeo-independent"};for _,root:=range roots{err:=filepath.WalkDir(root,func(p string,e fs.DirEntry,err error)error{if err!=nil{failures=append(failures,p+": "+err.Error());return nil};if e.IsDir()||e.Type()&os.ModeSymlink!=0||!strings.HasSuffix(p,".json")||(!strings.Contains(p,"worker")&&!strings.Contains(e.Name(),"policy")){return nil};if !strings.Contains(p,"/local-ci/workers/"){return nil};info,err:=e.Info();if err!=nil{return err};if info.Size()>1<<20{return nil};b,err:=os.ReadFile(p);if err!=nil{return err};var v map[string]any;if json.Unmarshal(b,&v)!=nil||v["proxy_port"]==nil||v["control_port"]==nil{return nil};rows=append(rows,map[string]any{"path":p,"id":v["id"],"agent_id":v["agent_id"],"proxy_port":v["proxy_port"],"control_port":v["control_port"]});return nil});if err!=nil{panic(err)}};b,_:=json.MarshalIndent(map[string]any{"roots":roots,"observed_at":time.Now().UTC(),"policies":rows,"read_errors":failures},"","  ");if err:=os.WriteFile("/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/port-policy-inventory.json",append(b,'\n'),0600);err!=nil{panic(err)};for _,r:=range rows{if r["proxy_port"]==float64(49202)||r["control_port"]==float64(49203){fmt.Println(r["id"],r["path"])}};fmt.Println("Policies",len(rows),"Read errors",len(failures))}
```

## Evidence 9: known-hosts.diff

SHA256 `c5372786b675dd78dfbba12c7c46c3145535a252b17f85a2e261fd347822fe41`

```text
0001: --- /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/known_hosts-v2	2026-09-20 19:50:00
0002: +++ /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/known_hosts	2026-09-20 19:50:00
0003: @@ -1,2 +1,2 @@
0004: -lima-colima-wp-linux-org ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILXqE00zA+7+HSE6BOZxzRIAyvgJF0nrTzD3sr6YgMB2
0005: +lima-colima-wp-linux-org ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICLErEHIreEqKhfkLzQCNaBHZTG4MUIl7QSRphI7fbBO
0006:  lima-colima-wp-control ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO3NPqJipnMgIV1ZA1y3rl18WtzkLygRsfZn8cAkR8vS
```

## Evidence 10: known_hosts

SHA256 `5d3cbd0deb9b05aab42c65a71171f62d11258c0c311b052350e1f573d5439e39`

```text
0001: lima-colima-wp-linux-org ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICLErEHIreEqKhfkLzQCNaBHZTG4MUIl7QSRphI7fbBO
0002: lima-colima-wp-control ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO3NPqJipnMgIV1ZA1y3rl18WtzkLygRsfZn8cAkR8vS
```

## Evidence 11: known_hosts-v2

SHA256 `f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c`

```text
0001: lima-colima-wp-linux-org ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILXqE00zA+7+HSE6BOZxzRIAyvgJF0nrTzD3sr6YgMB2
0002: lima-colima-wp-control ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIO3NPqJipnMgIV1ZA1y3rl18WtzkLygRsfZn8cAkR8vS
```

## Evidence 12: live-install.json

SHA256 `90445623ffa5de10aa2c7d2463d377ada5ce2943490d7a6372d80b0be7072243`

```text
0001: {"id":"org-runtime-worker-20260920-v3","policy_digest":"5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4","state":"CONFIGURED"}
```

## Evidence 13: offline-install.json

SHA256 `90445623ffa5de10aa2c7d2463d377ada5ce2943490d7a6372d80b0be7072243`

```text
0001: {"id":"org-runtime-worker-20260920-v3","policy_digest":"5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4","state":"CONFIGURED"}
```

## Evidence 14: offline-runtime/local-ci/workers/org-runtime-worker-20260920-v3/policy.json

SHA256 `5253385d12016b304f47985d45034228b6d6e264acee6a6b9d39b5a1856ba9b4`

```text
0001: {"schema":"zeo.worker-admission-policy/v2","id":"org-runtime-worker-20260920-v3","repository":"","repository_id":0,"agent_id":4,"url":"https://mac-mini.tail29b7b0.ts.net:8443","token_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","storage":{"colima_home":"/Volumes/ZeoOrg20260920/runtime-ci/colima","mount_point":"/Volumes/ZeoOrg20260920","volume_uuid":"283DC34E-1271-47EF-A696-21AB1555BE35","reserved_bytes":103079215104,"parent_mount_point":"/Volumes/AIPEMedia1","parent_volume_uuid":"8A5FA18C-96EE-3D0E-85CB-26CEF0389E85","parent_reserved_bytes":171798691840},"ssh":{"path":"/usr/bin/ssh","sha256":"17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"},"ssh_config":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf","sha256":"2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"},"known_hosts":{"path":"/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/known_hosts","sha256":"5d3cbd0deb9b05aab42c65a71171f62d11258c0c311b052350e1f573d5439e39"},"control_ssh_config":{"path":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf","sha256":"f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"},"control_ssh_host":"lima-colima-wp-control","worker_port_file":"/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config","control_port_file":"/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config","control_port_source_root":"/Volumes/ZeoCI20260914/runtime-ci/colima","socket_directory":"/Users/rodbot/.local/share/zeo/org-wps","ssh_host":"lima-colima-wp-linux-org","guest_root":"/home/rodbot.guest/org-worker-20260920","agent_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","environment_sha256":"b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718","service_sha256":"7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4","firewall_sha256":"778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0","firewall":[{"family":"iptables","chain":"ZEO_CI_EGRESS","rules":[["-m","conntrack","--ctstate","RELATED,ESTABLISHED","-j","RETURN"],["-d","192.168.5.3/32","-p","udp","-m","udp","--dport","53","-j","RETURN"],["-d","192.168.5.3/32","-p","tcp","-m","tcp","--dport","53","-j","RETURN"],["-d","0.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","10.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","100.64.0.0/10","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","127.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","169.254.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","172.16.0.0/12","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","192.168.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","224.0.0.0/4","-j","REJECT","--reject-with","icmp-port-unreachable"],["-j","RETURN"]]},{"family":"iptables","chain":"DOCKER-USER","rules":[["-i","br+","-j","ZEO_CI_EGRESS"],["-i","docker0","-j","ZEO_CI_EGRESS"]]},{"family":"iptables","chain":"INPUT","rules":[["-d","192.168.5.3/32","-i","br+","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","br+","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-i","br+","-j","REJECT","--reject-with","icmp-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp-port-unreachable"]]},{"family":"ip6tables","chain":"INPUT","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]},{"family":"ip6tables","chain":"FORWARD","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]}],"labels":"platform=linux/arm64,!pool=zeo-org-20260920,repo=*","memory_bytes":1610612736,"cpu_quota":150000,"proxy_port":49202,"control_port":49203,"control_remote_port":49000,"worker_port":49101,"repositories":[{"repository":"rodriveracom/org-zeroemployeeorg","repository_id":3},{"repository":"rodriveracom/zero-employee","repository_id":2}]}
```

## Evidence 15: operator-act3-comment.json

SHA256 `b913f21e547f764f1af93503a1f198e0d3201cd7684ac2067e056a3937113925`

```text
0001: {"url":"https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5751865321","html_url":"https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5751865321","issue_url":"https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/717","id":5751865321,"node_id":"IC_kwDOS8zl5M8AAAABVtZ_6Q","user":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?u=583cd7dbe3f91fad635b7d8045627e989f0f2a44&v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"created_at":"2026-09-20T18:48:12Z","updated_at":"2026-09-20T18:48:12Z","author_association":"OWNER","body":" rodbot@Mac-mini  ~/code/zeroemployeeorg/zero-employee-architect-reliability-20260916   codex/architect-operator-reliability-20260916  ls -l /Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-worker-admission-owner.json && shasum -a 256 /Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-worker-admission-owner.json\nrm /Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-worker-admission-owner.json\nls -la /Volumes/ZeoOrg20260920/runtime-ci/colima/ | grep -E 'admission-owner|capacity.lock'\n-rw-------@ 1 rodbot  staff  193 Sep 20 17:33 /Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-worker-admission-owner.json\n5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6  /Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-worker-admission-owner.json\n-rw-------@ 1 rodbot  staff    0 Sep 20 17:21 .zeo-ci-capacity.lock","reactions":{"url":"https://api.github.com/repos/rodriveracom/org-zeroemployeeorg/issues/comments/5751865321/reactions","total_count":0,"+1":0,"-1":0,"laugh":0,"hooray":0,"confused":0,"heart":0,"rocket":0,"eyes":0},"performed_via_github_app":null,"minimized":null,"pin":null}
```

## Evidence 16: pack.go

SHA256 `47cd20f96e7b02483d548a74462efd05b6ef00762b3fd945d812c3491e686529`

```text
0001: package main
0002: import("bytes";"crypto/sha256";"fmt";"io/fs";"os";"path/filepath";"strings")
0003: func main(){p:="/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3";var out bytes.Buffer;b,e:=os.ReadFile(p+"/PROCEDURE.md");if e!=nil{panic(e)};out.Write(b);i:=0;e=filepath.WalkDir(p,func(path string,d fs.DirEntry,err error)error{if err!=nil{return err};if d.IsDir(){if d.Name()=="download"{return filepath.SkipDir};return nil};n:=d.Name();if n=="activate-reviewed-v3"||n=="process-context.txt"||strings.HasPrefix(n,"issue-717-"){return nil};b,err:=os.ReadFile(path);if err!=nil{return err};i++;rel,_:=filepath.Rel(p,path);fmt.Fprintf(&out,"\n## Evidence %d: %s\n\nSHA256 `%x`\n\n```text\n",i,rel,sha256.Sum256(b));for j,line:=range strings.Split(strings.TrimSuffix(string(b),"\n"),"\n"){fmt.Fprintf(&out,"%04d: %s\n",j+1,line)};out.WriteString("```\n");return nil});if e!=nil{panic(e)};name:=p+"/issue-717-v3-go-activation-ready-v1.md";if e=os.WriteFile(name,out.Bytes(),0600);e!=nil{panic(e)};fmt.Printf("%d bytes SHA256 %x\n",out.Len(),sha256.Sum256(out.Bytes()))}
```

## Evidence 17: policy.diff

SHA256 `3a53319f07719a9302db4232519f3826a92950bb293440408332cb49c0c922c4`

```text
0001: --- /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/worker-policy-v2-pretty.json	2026-09-20 19:50:00
0002: +++ /Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/worker-policy.json	2026-09-20 19:50:00
0003: @@ -262,10 +262,10 @@
0004:    ],
0005:    "firewall_sha256": "778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0",
0006:    "guest_root": "/home/rodbot.guest/org-worker-20260920",
0007: -  "id": "org-runtime-worker-20260920-v2",
0008: +  "id": "org-runtime-worker-20260920-v3",
0009:    "known_hosts": {
0010: -    "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts",
0011: -    "sha256": "f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"
0012: +    "path": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/known_hosts",
0013: +    "sha256": "5d3cbd0deb9b05aab42c65a71171f62d11258c0c311b052350e1f573d5439e39"
0014:    },
0015:    "labels": "platform=linux/arm64,!pool=zeo-org-20260920,repo=*",
0016:    "memory_bytes": 1610612736,
```

## Evidence 18: port-policy-inventory.json

SHA256 `4e18f45bccaca82dffa89bd8db102ee08d07759f116fc0da9215acd7fbcdfe3e`

```text
0001: {
0002:   "observed_at": "2026-09-20T18:52:07.823127Z",
0003:   "policies": [
0004:     {
0005:       "agent_id": 4,
0006:       "control_port": 49103,
0007:       "id": "org-runtime-worker-20260920-v1",
0008:       "path": "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920/local-ci/workers/org-runtime-worker-20260920-v1/policy.json",
0009:       "proxy_port": 49102
0010:     },
0011:     {
0012:       "agent_id": 4,
0013:       "control_port": 49203,
0014:       "id": "org-runtime-worker-20260920-v2",
0015:       "path": "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920/local-ci/workers/org-runtime-worker-20260920-v2/policy.json",
0016:       "proxy_port": 49202
0017:     },
0018:     {
0019:       "agent_id": 4,
0020:       "control_port": 49203,
0021:       "id": "org-runtime-worker-20260920-v3",
0022:       "path": "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920/local-ci/workers/org-runtime-worker-20260920-v3/policy.json",
0023:       "proxy_port": 49202
0024:     },
0025:     {
0026:       "agent_id": 1,
0027:       "control_port": 49003,
0028:       "id": "negative-capacity",
0029:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-capacity/policy.json",
0030:       "proxy_port": 49002
0031:     },
0032:     {
0033:       "agent_id": 1,
0034:       "control_port": 49003,
0035:       "id": "negative-credential-unavailable",
0036:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-credential-unavailable/policy.json",
0037:       "proxy_port": 49002
0038:     },
0039:     {
0040:       "agent_id": 1,
0041:       "control_port": 49003,
0042:       "id": "negative-firewall-identity",
0043:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-firewall-identity/policy.json",
0044:       "proxy_port": 49002
0045:     },
0046:     {
0047:       "agent_id": 1,
0048:       "control_port": 49003,
0049:       "id": "negative-host-authentication",
0050:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-host-authentication/policy.json",
0051:       "proxy_port": 49002
0052:     },
0053:     {
0054:       "agent_id": 1,
0055:       "control_port": 49003,
0056:       "id": "negative-missing-mount",
0057:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-missing-mount/policy.json",
0058:       "proxy_port": 49002
0059:     },
0060:     {
0061:       "agent_id": 1,
0062:       "control_port": 49003,
0063:       "id": "negative-parent-identity",
0064:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-parent-identity/policy.json",
0065:       "proxy_port": 49002
0066:     },
0067:     {
0068:       "agent_id": 1,
0069:       "control_port": 49003,
0070:       "id": "negative-repository-filter",
0071:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-repository-filter/policy.json",
0072:       "proxy_port": 49002
0073:     },
0074:     {
0075:       "agent_id": 1,
0076:       "control_port": 49003,
0077:       "id": "negative-resource-limit",
0078:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-resource-limit/policy.json",
0079:       "proxy_port": 49002
0080:     },
0081:     {
0082:       "agent_id": 1,
0083:       "control_port": 49003,
0084:       "id": "negative-volume-identity",
0085:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v1/local-ci/workers/negative-volume-identity/policy.json",
0086:       "proxy_port": 49002
0087:     },
0088:     {
0089:       "agent_id": 1,
0090:       "control_port": 49003,
0091:       "id": "negative-capacity",
0092:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-capacity/policy.json",
0093:       "proxy_port": 49002
0094:     },
0095:     {
0096:       "agent_id": 1,
0097:       "control_port": 49003,
0098:       "id": "negative-credential-unavailable",
0099:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-credential-unavailable/policy.json",
0100:       "proxy_port": 49002
0101:     },
0102:     {
0103:       "agent_id": 1,
0104:       "control_port": 49003,
0105:       "id": "negative-firewall-identity",
0106:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-firewall-identity/policy.json",
0107:       "proxy_port": 49002
0108:     },
0109:     {
0110:       "agent_id": 1,
0111:       "control_port": 49003,
0112:       "id": "negative-host-authentication",
0113:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-host-authentication/policy.json",
0114:       "proxy_port": 49002
0115:     },
0116:     {
0117:       "agent_id": 1,
0118:       "control_port": 49003,
0119:       "id": "negative-missing-mount",
0120:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-missing-mount/policy.json",
0121:       "proxy_port": 49002
0122:     },
0123:     {
0124:       "agent_id": 1,
0125:       "control_port": 49003,
0126:       "id": "negative-parent-identity",
0127:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-parent-identity/policy.json",
0128:       "proxy_port": 49002
0129:     },
0130:     {
0131:       "agent_id": 1,
0132:       "control_port": 49003,
0133:       "id": "negative-repository-filter",
0134:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-repository-filter/policy.json",
0135:       "proxy_port": 49002
0136:     },
0137:     {
0138:       "agent_id": 1,
0139:       "control_port": 49003,
0140:       "id": "negative-resource-limit",
0141:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-resource-limit/policy.json",
0142:       "proxy_port": 49002
0143:     },
0144:     {
0145:       "agent_id": 1,
0146:       "control_port": 49003,
0147:       "id": "negative-volume-identity",
0148:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-negative-runtime-v2/local-ci/workers/negative-volume-identity/policy.json",
0149:       "proxy_port": 49002
0150:     },
0151:     {
0152:       "agent_id": 2,
0153:       "control_port": 49103,
0154:       "id": "ducktyper-worker-20260919-v1",
0155:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/ducktyper-worker-20260919-v1/policy.json",
0156:       "proxy_port": 49102
0157:     },
0158:     {
0159:       "agent_id": 2,
0160:       "control_port": 49103,
0161:       "id": "ducktyper-worker-20260919-v2",
0162:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/ducktyper-worker-20260919-v2/policy.json",
0163:       "proxy_port": 49102
0164:     },
0165:     {
0166:       "agent_id": 1,
0167:       "control_port": 49003,
0168:       "id": "org-worker-20260914-v3",
0169:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/org-worker-20260914-v3/policy.json",
0170:       "proxy_port": 49002
0171:     },
0172:     {
0173:       "agent_id": 1,
0174:       "control_port": 49003,
0175:       "id": "org-worker-20260914-v4",
0176:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/org-worker-20260914-v4/policy.json",
0177:       "proxy_port": 49002
0178:     },
0179:     {
0180:       "agent_id": 3,
0181:       "control_port": 49203,
0182:       "id": "zeoapp-worker-20260919-v1",
0183:       "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-runtime-v1/local-ci/workers/zeoapp-worker-20260919-v1/policy.json",
0184:       "proxy_port": 49202
0185:     },
0186:     {
0187:       "agent_id": 4,
0188:       "control_port": 49203,
0189:       "id": "org-runtime-worker-20260920-v1",
0190:       "path": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2/worker-port-correction-v1/offline-runtime/local-ci/workers/org-runtime-worker-20260920-v1/policy.json",
0191:       "proxy_port": 49202
0192:     },
0193:     {
0194:       "agent_id": 4,
0195:       "control_port": 49203,
0196:       "id": "org-runtime-worker-20260920-v3",
0197:       "path": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/offline-runtime/local-ci/workers/org-runtime-worker-20260920-v3/policy.json",
0198:       "proxy_port": 49202
0199:     },
0200:     {
0201:       "agent_id": 1,
0202:       "control_port": 49003,
0203:       "id": "org-worker-20260914-v4",
0204:       "path": "/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/offline-validation-root/local-ci/workers/org-worker-20260914-v4/policy.json",
0205:       "proxy_port": 49002
0206:     },
0207:     {
0208:       "agent_id": 1,
0209:       "control_port": 49003,
0210:       "id": "org-worker-20260914-v5",
0211:       "path": "/Users/rodbot/.local/share/zeo-independent/standing-controller-main-20260920/offline-validation-root/local-ci/workers/org-worker-20260914-v5/policy.json",
0212:       "proxy_port": 49002
0213:     },
0214:     {
0215:       "agent_id": 4,
0216:       "control_port": 49103,
0217:       "id": "org-runtime-worker-20260920-v1",
0218:       "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/offline-validation/local-ci/workers/org-runtime-worker-20260920-v1/policy.json",
0219:       "proxy_port": 49102
0220:     }
0221:   ],
0222:   "read_errors": null,
0223:   "roots": [
0224:     "/Users/rodbot/.local/share/zeo",
0225:     "/Users/rodbot/.local/share/zeo-independent"
0226:   ]
0227: }
```

## Evidence 19: preflight-325514132/clock.txt

SHA256 `2f3209532a0aaf821ffebc074d3195486fdd2ca8918db120c7ec6e8e2067ad3a`

```text
0001: Clock-setting capability remains absent from lima-guestagent
0002:        Server: 91.189.91.157 (ntp.ubuntu.com)
0003: Poll interval: 8min 32s (min: 32s; max 34min 8s)
0004:          Leap: normal
0005:       Version: 4
0006:       Stratum: 2
0007:     Reference: 84A36001
0008:     Precision: 1us (-24)
0009: Root distance: 22.574ms (max: 5s)
0010:        Offset: -32.600ms
0011:         Delay: 85.665ms
0012:        Jitter: 62.911ms
0013:  Packet count: 7
0014:     Frequency: +15.250ppm
```

## Evidence 20: preflight-325514132/guest-quiescence.txt

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
0001: 
```

## Evidence 21: preflight-325514132/image.json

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

## Evidence 22: preflight-325514132/ports.txt

SHA256 `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855`

```text
0001: 
```

## Evidence 23: preflight-325514132/v2-label.txt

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

## Evidence 24: preflight-325514132/v3-label-before.txt

SHA256 `9420073f85ea3a3dd686a1d80892213a8b45dd28c5c66f88ccc9c59201c4e550`

```text
0001: Bad request.
0002: Could not find service "org.zeroemployee.zeo.ci.worker.org.20260920.v3" in domain for user gui: 501
```

## Evidence 25: preflight-325514132/volume-uuid.txt

SHA256 `17af33c71bbdbf2ed211d6637c5e1ab7b5514c8b8bf40f67167c7c655c6ab89d`

```text
0001: 283DC34E-1271-47EF-A696-21AB1555BE35
```

## Evidence 26: preflight-325514132/volume.plist

SHA256 `01eecaee36d1e2fce319d96921b1214ba64958ea8da4e5dd304b889fc6beaf2e`

```text
0001: <?xml version="1.0" encoding="UTF-8"?>
0002: <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
0003: <plist version="1.0">
0004: <dict>
0005: 	<key>APFSContainerFree</key>
0006: 	<integer>199115534336</integer>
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
0029: 	<integer>6909255680</integer>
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

## Evidence 27: prepare.go

SHA256 `953884d5fd588a61803312dbac40cbbfe0b76cc6ae6f2e3bda51bf4b5437ab23`

```text
0001: package main
0002: 
0003: import (
0004: 	"bytes"
0005: 	"crypto/sha256"
0006: 	"encoding/json"
0007: 	"fmt"
0008: 	"os"
0009: 	"os/exec"
0010: 	"path/filepath"
0011: 	"strings"
0012: 	"syscall"
0013: 	"time"
0014: )
0015: 
0016: const p = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3"
0017: const prev = "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v2"
0018: const root = "/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920"
0019: const binary = "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64"
0020: 
0021: func ck(e error) {
0022: 	if e != nil {
0023: 		panic(e)
0024: 	}
0025: }
0026: func req(b bool, s string) {
0027: 	if !b {
0028: 		panic(s)
0029: 	}
0030: }
0031: func read(s string) []byte    { b, e := os.ReadFile(s); ck(e); return b }
0032: func sha(b []byte) string     { return fmt.Sprintf("%x", sha256.Sum256(b)) }
0033: func save(n string, b []byte) { ck(os.WriteFile(filepath.Join(p, n), b, 0600)) }
0034: func js(n string, v any)      { b, e := json.MarshalIndent(v, "", "  "); ck(e); save(n, append(b, '\n')) }
0035: func main() {
0036: 	syscall.Umask(0077)
0037: 	ck(os.Mkdir(p+"/preparation-dispatched", 0700))
0038: 	_, e := os.Lstat("/Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-worker-admission-owner.json")
0039: 	req(os.IsNotExist(e), "owner must be absent")
0040: 	_, e = os.Stat("/Volumes/ZeoOrg20260920/runtime-ci/colima/.zeo-ci-capacity.lock")
0041: 	ck(e)
0042: 	js("act3-independent-readback.json", map[string]any{"owner_absent": true, "capacity_lock_present": true, "observed_at": time.Now().UTC(), "operator_evidence": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/717#issuecomment-5751865321", "raw_owner_sha_before": "5467da3e95d6ebd7ecbae0542b5d352630f8e1f520d6e9cfbea8a8fbebf985e6", "policy_digest": "74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7", "removed_by": "operator, per posted shell transcript", "operator_removal_timestamp": "UNKNOWN; comment timestamp is publication time"})
0043: 	old := read(root + "/local-ci/workers/org-runtime-worker-20260920-v2/policy.json")
0044: 	req(sha(old) == "74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7", "v2 changed")
0045: 	save("worker-policy-v2.json", old)
0046: 	var policy map[string]json.RawMessage
0047: 	ck(json.Unmarshal(old, &policy))
0048: 	var known struct {
0049: 		Path string `json:"path"`
0050: 		SHA  string `json:"sha256"`
0051: 	}
0052: 	ck(json.Unmarshal(policy["known_hosts"], &known))
0053: 	kh := read(known.Path)
0054: 	req(sha(kh) == known.SHA, "old knownhosts changed")
0055: 	save("known_hosts-v2", kh)
0056: 	colima := "/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima"
0057: 	req(sha(read(colima)) == "55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf", "colima changed")
0058: 	cmd := exec.Command(colima, "ssh", "--profile", "wp-linux-org", "--", "sh", "-c", "set -eu; sudo ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub; sudo cat /etc/ssh/ssh_host_ed25519_key.pub")
0059: 	cmd.Env = append(os.Environ(), "COLIMA_HOME=/Volumes/ZeoOrg20260920/runtime-ci/colima")
0060: 	pub, e := cmd.Output()
0061: 	ck(e)
0062: 	save("guest-public-key-readback.txt", pub)
0063: 	lines := strings.Split(strings.TrimSpace(string(pub)), "\n")
0064: 	req(len(lines) == 2, "unexpected key output")
0065: 	proved := strings.TrimSpace(string(read(prev + "/r19-runbook-recovery-v1/act1-dispatched/hostkey-after.txt")))
0066: 	req(lines[0] == proved, "key changed since restart proof")
0067: 	fields := strings.Fields(lines[1])
0068: 	req(len(fields) >= 2 && fields[0] == "ssh-ed25519", "unexpected public key")
0069: 	var newKH bytes.Buffer
0070: 	org := 0
0071: 	control := 0
0072: 	for _, line := range bytes.SplitAfter(kh, []byte("\n")) {
0073: 		if len(line) == 0 {
0074: 			continue
0075: 		}
0076: 		if bytes.HasPrefix(line, []byte("lima-colima-wp-linux-org ")) {
0077: 			fmt.Fprintf(&newKH, "lima-colima-wp-linux-org %s %s\n", fields[0], fields[1])
0078: 			org++
0079: 		} else {
0080: 			newKH.Write(line)
0081: 			if bytes.HasPrefix(line, []byte("lima-colima-wp-control ")) {
0082: 				control++
0083: 			}
0084: 		}
0085: 	}
0086: 	req(org == 1 && control == 1, "knownhosts aliases unexpected")
0087: 	save("known_hosts", newKH.Bytes())
0088: 	policy["id"], _ = json.Marshal("org-runtime-worker-20260920-v3")
0089: 	policy["known_hosts"], _ = json.Marshal(map[string]string{"path": p + "/known_hosts", "sha256": sha(newKH.Bytes())})
0090: 	js("worker-policy.json", policy)
0091: 	// Compare semantic delta; retain unified diffs separately for readers.
0092: 	var newDoc, oldDoc map[string]json.RawMessage
0093: 	ck(json.Unmarshal(read(p+"/worker-policy.json"), &newDoc))
0094: 	ck(json.Unmarshal(old, &oldDoc))
0095: 	for k, v := range oldDoc {
0096: 		if k != "id" && k != "known_hosts" {
0097: 			var a, b any
0098: 			ck(json.Unmarshal(v, &a))
0099: 			ck(json.Unmarshal(newDoc[k], &b))
0100: 			aa, _ := json.Marshal(a)
0101: 			bb, _ := json.Marshal(b)
0102: 			req(bytes.Equal(aa, bb), "unexpected policy delta: "+k)
0103: 		}
0104: 	}
0105: 	js("worker-policy-v2-pretty.json", oldDoc)
0106: 	for _, pair := range [][3]string{{"policy.diff", "worker-policy-v2-pretty.json", "worker-policy.json"}, {"known-hosts.diff", "known_hosts-v2", "known_hosts"}} {
0107: 		c := exec.Command("/usr/bin/diff", "-u", p+"/"+pair[1], p+"/"+pair[2])
0108: 		b, err := c.CombinedOutput()
0109: 		if err != nil {
0110: 			ex, ok := err.(*exec.ExitError)
0111: 			req(ok && ex.ExitCode() == 1, "diff failed")
0112: 		}
0113: 		save(pair[0], b)
0114: 	}
0115: 	plist := read(prev + "/worker-port-correction-v1/immutable-policy-reconciliation/worker-v2.plist")
0116: 	plist = bytes.ReplaceAll(plist, []byte("org.zeroemployee.zeo.ci.worker.org.20260920.v2"), []byte("org.zeroemployee.zeo.ci.worker.org.20260920.v3"))
0117: 	plist = bytes.ReplaceAll(plist, []byte("org-runtime-worker-20260920-v2"), []byte("org-runtime-worker-20260920-v3"))
0118: 	save("worker.plist", plist)
0119: 	req(sha(read(binary)) == "54800dd4576da6ba0a70d8cffc08671df8c9fa7e77ea1974bb33399cfbfd98b1", "binary changed")
0120: 	ck(os.Mkdir(p+"/offline-runtime", 0700))
0121: 	for _, target := range []struct{ root, name string }{{p + "/offline-runtime", "offline-install.json"}, {root, "live-install.json"}} {
0122: 		r := exec.Command(binary, "ci", "worker", "install", "--runtime-root", target.root, "--file", p+"/worker-policy.json")
0123: 		b, err := r.CombinedOutput()
0124: 		save(target.name, b)
0125: 		ck(err)
0126: 	}
0127: 	actual := read(root + "/local-ci/workers/org-runtime-worker-20260920-v3/policy.json")
0128: 	save("installed-policy.json", actual)
0129: 	var live any
0130: 	ck(json.Unmarshal(actual, &live))
0131: 	var input any
0132: 	ck(json.Unmarshal(read(p+"/worker-policy.json"), &input))
0133: 	a, _ := json.Marshal(live)
0134: 	b, _ := json.Marshal(input)
0135: 	req(bytes.Equal(a, b), "installed policy mismatch")
0136: 	js("install-readback.json", map[string]any{"policy_digest": sha(actual), "known_hosts_sha256": sha(newKH.Bytes()), "v2_preserved": sha(read(root+"/local-ci/workers/org-runtime-worker-20260920-v2/policy.json")) == sha(old), "activation_performed": false})
0137: 	fmt.Println("V3 installed and read back; no activation. Digest", sha(actual))
0138: }
```

## Evidence 28: worker-policy-v2-pretty.json

SHA256 `18ce09f88c2920e34c3c9fc02075d435463d1f26954bdf9f3c7ae08905b6e1b7`

```text
0001: {
0002:   "agent_id": 4,
0003:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
0004:   "control_port": 49203,
0005:   "control_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
0006:   "control_port_source_root": "/Volumes/ZeoCI20260914/runtime-ci/colima",
0007:   "control_remote_port": 49000,
0008:   "control_ssh_config": {
0009:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf",
0010:     "sha256": "f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"
0011:   },
0012:   "control_ssh_host": "lima-colima-wp-control",
0013:   "cpu_quota": 150000,
0014:   "environment_sha256": "b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718",
0015:   "firewall": [
0016:     {
0017:       "family": "iptables",
0018:       "chain": "ZEO_CI_EGRESS",
0019:       "rules": [
0020:         [
0021:           "-m",
0022:           "conntrack",
0023:           "--ctstate",
0024:           "RELATED,ESTABLISHED",
0025:           "-j",
0026:           "RETURN"
0027:         ],
0028:         [
0029:           "-d",
0030:           "192.168.5.3/32",
0031:           "-p",
0032:           "udp",
0033:           "-m",
0034:           "udp",
0035:           "--dport",
0036:           "53",
0037:           "-j",
0038:           "RETURN"
0039:         ],
0040:         [
0041:           "-d",
0042:           "192.168.5.3/32",
0043:           "-p",
0044:           "tcp",
0045:           "-m",
0046:           "tcp",
0047:           "--dport",
0048:           "53",
0049:           "-j",
0050:           "RETURN"
0051:         ],
0052:         [
0053:           "-d",
0054:           "0.0.0.0/8",
0055:           "-j",
0056:           "REJECT",
0057:           "--reject-with",
0058:           "icmp-port-unreachable"
0059:         ],
0060:         [
0061:           "-d",
0062:           "10.0.0.0/8",
0063:           "-j",
0064:           "REJECT",
0065:           "--reject-with",
0066:           "icmp-port-unreachable"
0067:         ],
0068:         [
0069:           "-d",
0070:           "100.64.0.0/10",
0071:           "-j",
0072:           "REJECT",
0073:           "--reject-with",
0074:           "icmp-port-unreachable"
0075:         ],
0076:         [
0077:           "-d",
0078:           "127.0.0.0/8",
0079:           "-j",
0080:           "REJECT",
0081:           "--reject-with",
0082:           "icmp-port-unreachable"
0083:         ],
0084:         [
0085:           "-d",
0086:           "169.254.0.0/16",
0087:           "-j",
0088:           "REJECT",
0089:           "--reject-with",
0090:           "icmp-port-unreachable"
0091:         ],
0092:         [
0093:           "-d",
0094:           "172.16.0.0/12",
0095:           "-j",
0096:           "REJECT",
0097:           "--reject-with",
0098:           "icmp-port-unreachable"
0099:         ],
0100:         [
0101:           "-d",
0102:           "192.168.0.0/16",
0103:           "-j",
0104:           "REJECT",
0105:           "--reject-with",
0106:           "icmp-port-unreachable"
0107:         ],
0108:         [
0109:           "-d",
0110:           "224.0.0.0/4",
0111:           "-j",
0112:           "REJECT",
0113:           "--reject-with",
0114:           "icmp-port-unreachable"
0115:         ],
0116:         [
0117:           "-j",
0118:           "RETURN"
0119:         ]
0120:       ]
0121:     },
0122:     {
0123:       "family": "iptables",
0124:       "chain": "DOCKER-USER",
0125:       "rules": [
0126:         [
0127:           "-i",
0128:           "br+",
0129:           "-j",
0130:           "ZEO_CI_EGRESS"
0131:         ],
0132:         [
0133:           "-i",
0134:           "docker0",
0135:           "-j",
0136:           "ZEO_CI_EGRESS"
0137:         ]
0138:       ]
0139:     },
0140:     {
0141:       "family": "iptables",
0142:       "chain": "INPUT",
0143:       "rules": [
0144:         [
0145:           "-d",
0146:           "192.168.5.3/32",
0147:           "-i",
0148:           "br+",
0149:           "-p",
0150:           "tcp",
0151:           "-m",
0152:           "tcp",
0153:           "--dport",
0154:           "53",
0155:           "-j",
0156:           "ACCEPT"
0157:         ],
0158:         [
0159:           "-d",
0160:           "192.168.5.3/32",
0161:           "-i",
0162:           "br+",
0163:           "-p",
0164:           "udp",
0165:           "-m",
0166:           "udp",
0167:           "--dport",
0168:           "53",
0169:           "-j",
0170:           "ACCEPT"
0171:         ],
0172:         [
0173:           "-d",
0174:           "192.168.5.3/32",
0175:           "-i",
0176:           "docker0",
0177:           "-p",
0178:           "tcp",
0179:           "-m",
0180:           "tcp",
0181:           "--dport",
0182:           "53",
0183:           "-j",
0184:           "ACCEPT"
0185:         ],
0186:         [
0187:           "-d",
0188:           "192.168.5.3/32",
0189:           "-i",
0190:           "docker0",
0191:           "-p",
0192:           "udp",
0193:           "-m",
0194:           "udp",
0195:           "--dport",
0196:           "53",
0197:           "-j",
0198:           "ACCEPT"
0199:         ],
0200:         [
0201:           "-i",
0202:           "br+",
0203:           "-j",
0204:           "REJECT",
0205:           "--reject-with",
0206:           "icmp-port-unreachable"
0207:         ],
0208:         [
0209:           "-i",
0210:           "docker0",
0211:           "-j",
0212:           "REJECT",
0213:           "--reject-with",
0214:           "icmp-port-unreachable"
0215:         ]
0216:       ]
0217:     },
0218:     {
0219:       "family": "ip6tables",
0220:       "chain": "INPUT",
0221:       "rules": [
0222:         [
0223:           "-i",
0224:           "br+",
0225:           "-j",
0226:           "REJECT",
0227:           "--reject-with",
0228:           "icmp6-port-unreachable"
0229:         ],
0230:         [
0231:           "-i",
0232:           "docker0",
0233:           "-j",
0234:           "REJECT",
0235:           "--reject-with",
0236:           "icmp6-port-unreachable"
0237:         ]
0238:       ]
0239:     },
0240:     {
0241:       "family": "ip6tables",
0242:       "chain": "FORWARD",
0243:       "rules": [
0244:         [
0245:           "-i",
0246:           "br+",
0247:           "-j",
0248:           "REJECT",
0249:           "--reject-with",
0250:           "icmp6-port-unreachable"
0251:         ],
0252:         [
0253:           "-i",
0254:           "docker0",
0255:           "-j",
0256:           "REJECT",
0257:           "--reject-with",
0258:           "icmp6-port-unreachable"
0259:         ]
0260:       ]
0261:     }
0262:   ],
0263:   "firewall_sha256": "778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0",
0264:   "guest_root": "/home/rodbot.guest/org-worker-20260920",
0265:   "id": "org-runtime-worker-20260920-v2",
0266:   "known_hosts": {
0267:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts",
0268:     "sha256": "f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"
0269:   },
0270:   "labels": "platform=linux/arm64,!pool=zeo-org-20260920,repo=*",
0271:   "memory_bytes": 1610612736,
0272:   "proxy_port": 49202,
0273:   "repositories": [
0274:     {
0275:       "repository": "rodriveracom/org-zeroemployeeorg",
0276:       "repository_id": 3
0277:     },
0278:     {
0279:       "repository": "rodriveracom/zero-employee",
0280:       "repository_id": 2
0281:     }
0282:   ],
0283:   "repository": "",
0284:   "repository_id": 0,
0285:   "schema": "zeo.worker-admission-policy/v2",
0286:   "service_sha256": "7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4",
0287:   "socket_directory": "/Users/rodbot/.local/share/zeo/org-wps",
0288:   "ssh": {
0289:     "path": "/usr/bin/ssh",
0290:     "sha256": "17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"
0291:   },
0292:   "ssh_config": {
0293:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf",
0294:     "sha256": "2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"
0295:   },
0296:   "ssh_host": "lima-colima-wp-linux-org",
0297:   "storage": {
0298:     "colima_home": "/Volumes/ZeoOrg20260920/runtime-ci/colima",
0299:     "mount_point": "/Volumes/ZeoOrg20260920",
0300:     "volume_uuid": "283DC34E-1271-47EF-A696-21AB1555BE35",
0301:     "reserved_bytes": 103079215104,
0302:     "parent_mount_point": "/Volumes/AIPEMedia1",
0303:     "parent_volume_uuid": "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85",
0304:     "parent_reserved_bytes": 171798691840
0305:   },
0306:   "token_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
0307:   "url": "https://mac-mini.tail29b7b0.ts.net:8443",
0308:   "worker_port": 49101,
0309:   "worker_port_file": "/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config"
0310: }
```

## Evidence 29: worker-policy-v2.json

SHA256 `74d31855503ac4e26ce26a17286e0e8f38995d2a45f25463e6431b1527c4fad7`

```text
0001: {"schema":"zeo.worker-admission-policy/v2","id":"org-runtime-worker-20260920-v2","repository":"","repository_id":0,"agent_id":4,"url":"https://mac-mini.tail29b7b0.ts.net:8443","token_file":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token","storage":{"colima_home":"/Volumes/ZeoOrg20260920/runtime-ci/colima","mount_point":"/Volumes/ZeoOrg20260920","volume_uuid":"283DC34E-1271-47EF-A696-21AB1555BE35","reserved_bytes":103079215104,"parent_mount_point":"/Volumes/AIPEMedia1","parent_volume_uuid":"8A5FA18C-96EE-3D0E-85CB-26CEF0389E85","parent_reserved_bytes":171798691840},"ssh":{"path":"/usr/bin/ssh","sha256":"17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"},"ssh_config":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf","sha256":"2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"},"known_hosts":{"path":"/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/known_hosts","sha256":"f0c84d31755e3f352e633d5dd1633cf0a1c4d9131e70083e4fe7735afc692c2c"},"control_ssh_config":{"path":"/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf","sha256":"f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"},"control_ssh_host":"lima-colima-wp-control","worker_port_file":"/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config","control_port_file":"/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config","control_port_source_root":"/Volumes/ZeoCI20260914/runtime-ci/colima","socket_directory":"/Users/rodbot/.local/share/zeo/org-wps","ssh_host":"lima-colima-wp-linux-org","guest_root":"/home/rodbot.guest/org-worker-20260920","agent_sha256":"0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831","environment_sha256":"b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718","service_sha256":"7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4","firewall_sha256":"778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0","firewall":[{"family":"iptables","chain":"ZEO_CI_EGRESS","rules":[["-m","conntrack","--ctstate","RELATED,ESTABLISHED","-j","RETURN"],["-d","192.168.5.3/32","-p","udp","-m","udp","--dport","53","-j","RETURN"],["-d","192.168.5.3/32","-p","tcp","-m","tcp","--dport","53","-j","RETURN"],["-d","0.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","10.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","100.64.0.0/10","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","127.0.0.0/8","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","169.254.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","172.16.0.0/12","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","192.168.0.0/16","-j","REJECT","--reject-with","icmp-port-unreachable"],["-d","224.0.0.0/4","-j","REJECT","--reject-with","icmp-port-unreachable"],["-j","RETURN"]]},{"family":"iptables","chain":"DOCKER-USER","rules":[["-i","br+","-j","ZEO_CI_EGRESS"],["-i","docker0","-j","ZEO_CI_EGRESS"]]},{"family":"iptables","chain":"INPUT","rules":[["-d","192.168.5.3/32","-i","br+","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","br+","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","tcp","-m","tcp","--dport","53","-j","ACCEPT"],["-d","192.168.5.3/32","-i","docker0","-p","udp","-m","udp","--dport","53","-j","ACCEPT"],["-i","br+","-j","REJECT","--reject-with","icmp-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp-port-unreachable"]]},{"family":"ip6tables","chain":"INPUT","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]},{"family":"ip6tables","chain":"FORWARD","rules":[["-i","br+","-j","REJECT","--reject-with","icmp6-port-unreachable"],["-i","docker0","-j","REJECT","--reject-with","icmp6-port-unreachable"]]}],"labels":"platform=linux/arm64,!pool=zeo-org-20260920,repo=*","memory_bytes":1610612736,"cpu_quota":150000,"proxy_port":49202,"control_port":49203,"control_remote_port":49000,"worker_port":49101,"repositories":[{"repository":"rodriveracom/org-zeroemployeeorg","repository_id":3},{"repository":"rodriveracom/zero-employee","repository_id":2}]}
```

## Evidence 30: worker-policy.json

SHA256 `7b41bbe856855b1c7d503129ff55fd92551816177b9a268a3cdfd3cb14fe37b9`

```text
0001: {
0002:   "agent_id": 4,
0003:   "agent_sha256": "0ba05b5f593295ef07e516b942df675eef18f50c1c1e5fc4de279c05ef8f4831",
0004:   "control_port": 49203,
0005:   "control_port_file": "/Volumes/ZeoCI20260914/runtime-ci/colima/_lima/colima-wp-control/ssh.config",
0006:   "control_port_source_root": "/Volumes/ZeoCI20260914/runtime-ci/colima",
0007:   "control_remote_port": 49000,
0008:   "control_ssh_config": {
0009:     "path": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/worker-admission-policy-v1/wp-control.conf",
0010:     "sha256": "f7c8b7189dfc1d793d83cea250d8941dbe8983368af9de25b26c95ca2e86c9c6"
0011:   },
0012:   "control_ssh_host": "lima-colima-wp-control",
0013:   "cpu_quota": 150000,
0014:   "environment_sha256": "b1a5f4bcd537002ba38de862bfce11e6d690ddf7379e33da31d76aaaf8186718",
0015:   "firewall": [
0016:     {
0017:       "family": "iptables",
0018:       "chain": "ZEO_CI_EGRESS",
0019:       "rules": [
0020:         [
0021:           "-m",
0022:           "conntrack",
0023:           "--ctstate",
0024:           "RELATED,ESTABLISHED",
0025:           "-j",
0026:           "RETURN"
0027:         ],
0028:         [
0029:           "-d",
0030:           "192.168.5.3/32",
0031:           "-p",
0032:           "udp",
0033:           "-m",
0034:           "udp",
0035:           "--dport",
0036:           "53",
0037:           "-j",
0038:           "RETURN"
0039:         ],
0040:         [
0041:           "-d",
0042:           "192.168.5.3/32",
0043:           "-p",
0044:           "tcp",
0045:           "-m",
0046:           "tcp",
0047:           "--dport",
0048:           "53",
0049:           "-j",
0050:           "RETURN"
0051:         ],
0052:         [
0053:           "-d",
0054:           "0.0.0.0/8",
0055:           "-j",
0056:           "REJECT",
0057:           "--reject-with",
0058:           "icmp-port-unreachable"
0059:         ],
0060:         [
0061:           "-d",
0062:           "10.0.0.0/8",
0063:           "-j",
0064:           "REJECT",
0065:           "--reject-with",
0066:           "icmp-port-unreachable"
0067:         ],
0068:         [
0069:           "-d",
0070:           "100.64.0.0/10",
0071:           "-j",
0072:           "REJECT",
0073:           "--reject-with",
0074:           "icmp-port-unreachable"
0075:         ],
0076:         [
0077:           "-d",
0078:           "127.0.0.0/8",
0079:           "-j",
0080:           "REJECT",
0081:           "--reject-with",
0082:           "icmp-port-unreachable"
0083:         ],
0084:         [
0085:           "-d",
0086:           "169.254.0.0/16",
0087:           "-j",
0088:           "REJECT",
0089:           "--reject-with",
0090:           "icmp-port-unreachable"
0091:         ],
0092:         [
0093:           "-d",
0094:           "172.16.0.0/12",
0095:           "-j",
0096:           "REJECT",
0097:           "--reject-with",
0098:           "icmp-port-unreachable"
0099:         ],
0100:         [
0101:           "-d",
0102:           "192.168.0.0/16",
0103:           "-j",
0104:           "REJECT",
0105:           "--reject-with",
0106:           "icmp-port-unreachable"
0107:         ],
0108:         [
0109:           "-d",
0110:           "224.0.0.0/4",
0111:           "-j",
0112:           "REJECT",
0113:           "--reject-with",
0114:           "icmp-port-unreachable"
0115:         ],
0116:         [
0117:           "-j",
0118:           "RETURN"
0119:         ]
0120:       ]
0121:     },
0122:     {
0123:       "family": "iptables",
0124:       "chain": "DOCKER-USER",
0125:       "rules": [
0126:         [
0127:           "-i",
0128:           "br+",
0129:           "-j",
0130:           "ZEO_CI_EGRESS"
0131:         ],
0132:         [
0133:           "-i",
0134:           "docker0",
0135:           "-j",
0136:           "ZEO_CI_EGRESS"
0137:         ]
0138:       ]
0139:     },
0140:     {
0141:       "family": "iptables",
0142:       "chain": "INPUT",
0143:       "rules": [
0144:         [
0145:           "-d",
0146:           "192.168.5.3/32",
0147:           "-i",
0148:           "br+",
0149:           "-p",
0150:           "tcp",
0151:           "-m",
0152:           "tcp",
0153:           "--dport",
0154:           "53",
0155:           "-j",
0156:           "ACCEPT"
0157:         ],
0158:         [
0159:           "-d",
0160:           "192.168.5.3/32",
0161:           "-i",
0162:           "br+",
0163:           "-p",
0164:           "udp",
0165:           "-m",
0166:           "udp",
0167:           "--dport",
0168:           "53",
0169:           "-j",
0170:           "ACCEPT"
0171:         ],
0172:         [
0173:           "-d",
0174:           "192.168.5.3/32",
0175:           "-i",
0176:           "docker0",
0177:           "-p",
0178:           "tcp",
0179:           "-m",
0180:           "tcp",
0181:           "--dport",
0182:           "53",
0183:           "-j",
0184:           "ACCEPT"
0185:         ],
0186:         [
0187:           "-d",
0188:           "192.168.5.3/32",
0189:           "-i",
0190:           "docker0",
0191:           "-p",
0192:           "udp",
0193:           "-m",
0194:           "udp",
0195:           "--dport",
0196:           "53",
0197:           "-j",
0198:           "ACCEPT"
0199:         ],
0200:         [
0201:           "-i",
0202:           "br+",
0203:           "-j",
0204:           "REJECT",
0205:           "--reject-with",
0206:           "icmp-port-unreachable"
0207:         ],
0208:         [
0209:           "-i",
0210:           "docker0",
0211:           "-j",
0212:           "REJECT",
0213:           "--reject-with",
0214:           "icmp-port-unreachable"
0215:         ]
0216:       ]
0217:     },
0218:     {
0219:       "family": "ip6tables",
0220:       "chain": "INPUT",
0221:       "rules": [
0222:         [
0223:           "-i",
0224:           "br+",
0225:           "-j",
0226:           "REJECT",
0227:           "--reject-with",
0228:           "icmp6-port-unreachable"
0229:         ],
0230:         [
0231:           "-i",
0232:           "docker0",
0233:           "-j",
0234:           "REJECT",
0235:           "--reject-with",
0236:           "icmp6-port-unreachable"
0237:         ]
0238:       ]
0239:     },
0240:     {
0241:       "family": "ip6tables",
0242:       "chain": "FORWARD",
0243:       "rules": [
0244:         [
0245:           "-i",
0246:           "br+",
0247:           "-j",
0248:           "REJECT",
0249:           "--reject-with",
0250:           "icmp6-port-unreachable"
0251:         ],
0252:         [
0253:           "-i",
0254:           "docker0",
0255:           "-j",
0256:           "REJECT",
0257:           "--reject-with",
0258:           "icmp6-port-unreachable"
0259:         ]
0260:       ]
0261:     }
0262:   ],
0263:   "firewall_sha256": "778e14356e86b58aa97f8d7d9decf8e39e1d0e321217bd4c2a0d5f03d123a7f0",
0264:   "guest_root": "/home/rodbot.guest/org-worker-20260920",
0265:   "id": "org-runtime-worker-20260920-v3",
0266:   "known_hosts": {
0267:     "path": "/Users/rodbot/.local/share/zeo-independent/r16a-transfer-20260920/standing-activation-review-v3/known_hosts",
0268:     "sha256": "5d3cbd0deb9b05aab42c65a71171f62d11258c0c311b052350e1f573d5439e39"
0269:   },
0270:   "labels": "platform=linux/arm64,!pool=zeo-org-20260920,repo=*",
0271:   "memory_bytes": 1610612736,
0272:   "proxy_port": 49202,
0273:   "repositories": [
0274:     {
0275:       "repository": "rodriveracom/org-zeroemployeeorg",
0276:       "repository_id": 3
0277:     },
0278:     {
0279:       "repository": "rodriveracom/zero-employee",
0280:       "repository_id": 2
0281:     }
0282:   ],
0283:   "repository": "",
0284:   "repository_id": 0,
0285:   "schema": "zeo.worker-admission-policy/v2",
0286:   "service_sha256": "7d6cf4d1c08b4db89ebc131f2c6e0288b9dad1060f4a612de6c70a7bf41b6db4",
0287:   "socket_directory": "/Users/rodbot/.local/share/zeo/org-wps",
0288:   "ssh": {
0289:     "path": "/usr/bin/ssh",
0290:     "sha256": "17542914a3fb55e7efeb35a90d594a21c84bf6a4cfe1fc8ddff5606dc2658fc3"
0291:   },
0292:   "ssh_config": {
0293:     "path": "/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/wp-linux-org.conf",
0294:     "sha256": "2667d8df29073de09538aed0c4f89ca5688e068dacb0cce2044db4e4bce58ef9"
0295:   },
0296:   "ssh_host": "lima-colima-wp-linux-org",
0297:   "storage": {
0298:     "colima_home": "/Volumes/ZeoOrg20260920/runtime-ci/colima",
0299:     "mount_point": "/Volumes/ZeoOrg20260920",
0300:     "volume_uuid": "283DC34E-1271-47EF-A696-21AB1555BE35",
0301:     "reserved_bytes": 103079215104,
0302:     "parent_mount_point": "/Volumes/AIPEMedia1",
0303:     "parent_volume_uuid": "8A5FA18C-96EE-3D0E-85CB-26CEF0389E85",
0304:     "parent_reserved_bytes": 171798691840
0305:   },
0306:   "token_file": "/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1/connected-acceptance-runtime-v1/server-token",
0307:   "url": "https://mac-mini.tail29b7b0.ts.net:8443",
0308:   "worker_port": 49101,
0309:   "worker_port_file": "/Volumes/ZeoOrg20260920/runtime-ci/colima/_lima/colima-wp-linux-org/ssh.config"
0310: }
```

## Evidence 31: worker.plist

SHA256 `f7f20f9606d6cff82daf516918911687cc5eeffa1f9a8136e412d027bd7a907e`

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
0012: 		<string>/usr/bin:/bin:/usr/sbin:/sbin</string>
0013: 	</dict>
0014: 	<key>ExitTimeOut</key>
0015: 	<integer>40</integer>
0016: 	<key>KeepAlive</key>
0017: 	<dict>
0018: 		<key>SuccessfulExit</key>
0019: 		<false/>
0020: 	</dict>
0021: 	<key>Label</key>
0022: 	<string>org.zeroemployee.zeo.ci.worker.org.20260920.v3</string>
0023: 	<key>LowPriorityIO</key>
0024: 	<true/>
0025: 	<key>ProcessType</key>
0026: 	<string>Background</string>
0027: 	<key>ProgramArguments</key>
0028: 	<array>
0029: 		<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/qualified/zeo-darwin-arm64</string>
0030: 		<string>ci</string>
0031: 		<string>worker</string>
0032: 		<string>serve</string>
0033: 		<string>--runtime-root</string>
0034: 		<string>/Users/rodbot/.local/share/zeo/org-runtime-worker-20260920</string>
0035: 		<string>--plan</string>
0036: 		<string>org-runtime-worker-20260920-v3</string>
0037: 		<string>--resting-exit</string>
0038: 	</array>
0039: 	<key>RunAtLoad</key>
0040: 	<true/>
0041: 	<key>StandardErrorPath</key>
0042: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stderr</string>
0043: 	<key>StandardOutPath</key>
0044: 	<string>/Users/rodbot/.local/share/zeo-independent/standing-main-6f26535b-20260920/venue-finalization-v1/worker.stdout</string>
0045: 	<key>ThrottleInterval</key>
0046: 	<integer>10</integer>
0047: </dict>
0048: </plist>
```
